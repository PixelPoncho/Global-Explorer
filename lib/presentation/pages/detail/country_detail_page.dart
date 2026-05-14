// Country detail page — full statistics, photos, news, and borders for one country.
//
// The page hands off to _DetailScaffold once CountryDetailLoaded is emitted.
// CustomScrollView with a pinned SliverAppBar lets the app bar stay visible while
// the content beneath it scrolls. Photos and news are loaded in parallel with the
// country data (see CountryDetailCubit) and rendered only when present, so the
// page is useful even when those APIs are unavailable.

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:global_explorer/data/repositories/country_repository.dart';
import 'package:global_explorer/models/country.dart';
import 'package:global_explorer/models/news.dart';
import 'package:global_explorer/models/photo.dart';
import 'package:global_explorer/presentation/pages/detail/cubit/country_detail_cubit.dart';
import 'package:global_explorer/presentation/widgets/app_error_widget.dart';
import 'package:global_explorer/presentation/widgets/flag_image.dart';
import 'package:global_explorer/presentation/widgets/theme_toggle_button.dart';
import 'package:global_explorer/presentation/widgets/loading_shimmer.dart';
import 'package:global_explorer/service_locator.dart';

class CountryDetailPage extends StatefulWidget {
  final Country country;
  const CountryDetailPage({super.key, required this.country});

  @override
  State<CountryDetailPage> createState() => _CountryDetailPageState();
}

class _CountryDetailPageState extends State<CountryDetailPage> {
  /// Kick off parallel data loading as soon as the page is mounted.
  @override
  void initState() {
    super.initState();
    context.read<CountryDetailCubit>().loadCountryDetail(widget.country);
  }

  /// Routes to shimmer, error, or the loaded scaffold based on current cubit state.
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CountryDetailCubit, CountryDetailState>(
      builder: (context, state) {
        if (state is CountryDetailLoading) {
          return const CountryDetailShimmer();
        }
        if (state is CountryDetailError) {
          return Scaffold(
            appBar: AppBar(),
            body: AppErrorWidget(
              message: state.message,
              onRetry: () => context
                  .read<CountryDetailCubit>()
                  .loadCountryDetail(widget.country),
            ),
          );
        }
        if (state is CountryDetailLoaded) {
          return _DetailScaffold(state: state);
        }
        return const Scaffold(body: SizedBox.shrink());
      },
    );
  }
}

class _DetailScaffold extends StatelessWidget {
  final CountryDetailLoaded state;
  const _DetailScaffold({required this.state});

  /// Builds the pinned SliverAppBar and the scrollable content sections.
  @override
  Widget build(BuildContext context) {
    final country = state.country;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            leading: const MouseRegion(
              cursor: SystemMouseCursors.click,
              child: BackButton(),
            ),
            title: Row(
              children: [
                FlagImage(code: country.code, width: 48, height: 33),
                const SizedBox(width: 10),
                Expanded(child: Text(country.name)),
              ],
            ),
            actions: [
              const ThemeToggleButton(),
              IconButton(
                tooltip: state.isFavorite ? 'Remove favorite' : 'Add favorite',
                mouseCursor: SystemMouseCursors.click,
                icon: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 250),
                  child: Icon(
                    state.isFavorite ? Icons.favorite : Icons.favorite_border,
                    key: ValueKey(state.isFavorite),
                    color: state.isFavorite ? Colors.red : null,
                  ),
                ),
                onPressed: () =>
                    context.read<CountryDetailCubit>().toggleFavorite(),
              ),
            ],
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                _InfoSection(country: country),
                if (country.allLanguages.isNotEmpty) ...[
                  const SizedBox(height: 24),
                  _LanguagesSection(languages: country.allLanguages),
                ],
                if (country.borders != null && country.borders!.isNotEmpty) ...[
                  const SizedBox(height: 24),
                  _BordersSection(borders: country.borders!),
                ],
                if (country.timezones != null &&
                    country.timezones!.isNotEmpty) ...[
                  const SizedBox(height: 24),
                  _TimezonesSection(timezones: country.timezones!),
                ],
                if (state.news.isNotEmpty) ...[
                  const SizedBox(height: 24),
                  _NewsSection(articles: state.news),
                ],
                const SizedBox(height: 24),
                _PhotoGrid(photos: state.photos.toList()),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoSection extends StatelessWidget {
  final Country country;
  const _InfoSection({required this.country});

  /// Renders the Details section with region, capital, population, area, and currency rows.
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SectionHeader('Details'),
        const SizedBox(height: 12),
        _InfoRow('Region', country.region),
        if (country.subregion != null)
          _InfoRow('Subregion', country.subregion!),
        if (country.capital != null) _InfoRow('Capital', country.capital!),
        _InfoRow('Population', country.formattedPopulation),
        if (country.area != null)
          _InfoRow('Area', '${country.formattedArea} km²'),
        if (country.primaryCurrency != null)
          _InfoRow('Currency', country.primaryCurrency!),
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  const _InfoRow(this.label, this.value);

  /// Renders a fixed-width label column and an expanded value column in a Row.
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 110,
            child: Text(
              label,
              style: theme.textTheme.bodyMedium
                  ?.copyWith(color: theme.colorScheme.outline),
            ),
          ),
          Expanded(
            child: Text(value, style: theme.textTheme.bodyMedium),
          ),
        ],
      ),
    );
  }
}

class _BordersSection extends StatelessWidget {
  final List<String> borders;
  const _BordersSection({required this.borders});

  /// Renders each border country as a tappable ActionChip that navigates to its detail page.
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SectionHeader('Borders'),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: borders.map((code) => _BorderChip(code: code)).toList(),
        ),
      ],
    );
  }
}

class _BorderChip extends StatefulWidget {
  final String code;
  const _BorderChip({required this.code});

  @override
  State<_BorderChip> createState() => _BorderChipState();
}

class _BorderChipState extends State<_BorderChip> {
  Country? _country;

  /// Resolve the cca3 border code to a full Country object for the chip label.
  @override
  void initState() {
    super.initState();
    getIt<CountryRepository>().getCountryByCode(widget.code).then((c) {
      if (mounted && c != null) setState(() => _country = c);
    });
  }

  /// Shows the country name if resolved, otherwise falls back to the raw code.
  @override
  Widget build(BuildContext context) {
    return ActionChip(
      label: Text(_country?.name ?? widget.code),
      mouseCursor: SystemMouseCursors.click,
      onPressed: () {
        final country = _country;
        if (country != null) {
          final location = GoRouterState.of(context).matchedLocation;
          final prefix = location.startsWith('/favorites') ? '/favorites' : '';
          context.push('$prefix/country/${country.code}', extra: country);
        }
      },
    );
  }
}

class _TimezonesSection extends StatelessWidget {
  final List<String> timezones;
  const _TimezonesSection({required this.timezones});

  /// Renders each timezone string as a chip in a Wrap layout.
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SectionHeader('Timezones'),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: timezones
              .map((tz) =>
                  Chip(label: Text(tz, style: const TextStyle(fontSize: 12))))
              .toList(),
        ),
      ],
    );
  }
}

class _LanguagesSection extends StatelessWidget {
  final List<String> languages;
  const _LanguagesSection({required this.languages});

  /// Renders each official language as a chip in a Wrap layout.
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SectionHeader('Languages'),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: languages
              .map((lang) => Chip(
                    label: Text(lang, style: const TextStyle(fontSize: 12)),
                  ))
              .toList(),
        ),
      ],
    );
  }
}

class _PhotoGrid extends StatelessWidget {
  final List<Photo> photos;
  const _PhotoGrid({required this.photos});

  /// Renders up to 4 photos in a 2-column grid, or an "No Images Available" message if empty.
  @override
  Widget build(BuildContext context) {
    if (photos.isEmpty) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _SectionHeader('Photos'),
          const SizedBox(height: 8),
          Text(
            'No Images Available',
            style: Theme.of(context)
                .textTheme
                .bodyMedium
                ?.copyWith(fontStyle: FontStyle.italic),
          ),
        ],
      );
    }
    final display = photos.take(4).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Photos', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 12),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
            childAspectRatio: 1.2,
          ),
          itemCount: display.length,
          itemBuilder: (_, i) => ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: CachedNetworkImage(
              imageUrl: display[i].thumbnailUrl,
              fit: BoxFit.cover,
              placeholder: (_, __) => Container(
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
              ),
              errorWidget: (_, __, ___) => Container(
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
                child: const Icon(Icons.broken_image_outlined),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _NewsSection extends StatelessWidget {
  final List<NewsArticle> articles;
  const _NewsSection({required this.articles});

  /// Renders up to 5 news cards; each card launches the article URL in an external browser.
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SectionHeader('Latest News'),
        const SizedBox(height: 12),
        ...articles.take(5).map(
              (a) => Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () async {
                    final uri = Uri.tryParse(a.url);
                    if (uri != null && await canLaunchUrl(uri)) {
                      await launchUrl(uri,
                          mode: LaunchMode.externalApplication);
                    }
                  },
                  child: ListTile(
                    contentPadding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    title: Text(
                      a.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyMedium
                          ?.copyWith(fontWeight: FontWeight.w500),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(
                        '${a.source} · ${a.relativeTime}',
                        style: theme.textTheme.bodySmall
                            ?.copyWith(color: theme.colorScheme.outline),
                      ),
                    ),
                    trailing: Icon(
                      Icons.open_in_new,
                      size: 16,
                      color: theme.colorScheme.outline,
                    ),
                  ),
                ),
              ),
            )
      ],
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader(this.title);

  /// Renders the section title using the titleLarge text style.
  @override
  Widget build(BuildContext context) {
    return Text(title, style: Theme.of(context).textTheme.titleLarge);
  }
}
