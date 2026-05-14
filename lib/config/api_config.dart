// Central configuration for all external API constants, timeouts, and cache TTLs.
//
// Keeping these values in one place means a base URL change or cache-duration
// tweak is a single-line edit rather than a grep-and-replace across repositories.
// ApiErrors and HttpHeaders are co-located here because they exist solely to
// support the APIs defined above.

/// API configuration constants for Global Explorer
class ApiConfig {
  // REST Countries API - No authentication required
  static const String restCountriesBaseUrl = 'https://restcountries.com/v3.1';

  // NewsAPI Configuration
  static const String newsApiBaseUrl = 'https://newsapi.org/v2';
  // UPDATE WITH YOUR API KEY
  static const String newsApiKey = '<YOUR NEWS API KEY>';
  
  // Unsplash API Configuration 
  static const String unsplashBaseUrl = 'https://api.unsplash.com';
  // UPDATE WITH YOUR API KEY
  static const String unsplashAccessKey = '<YOUR UNSPLASH ACCESS KEY>';

  // HTTP Configuration
  static const Duration connectionTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);

  // Cache Configuration
  static const Duration photoCacheDuration = Duration(days: 30);
  static const Duration searchCacheDuration = Duration(hours: 1);

  // Request Limits
  static const int newsArticlesLimit = 25;
  static const int newsArticlesPerCountry = 25;
  static const int photosPerCountryLimit = 10;
  static const int countriesPerPage = 50;

  // Cache Durations (per data type)
  static const Duration newsCacheDuration = Duration(hours: 24);

  // Debounce Durations
  static const Duration searchDebounce = Duration(milliseconds: 500);
}

/// API error messages
class ApiErrors {
  static const String connectionError = 'Failed to connect to the server';
  static const String timeoutError = 'Request timed out. Please try again.';
  static const String serverError = 'Server error occurred';
  static const String notFoundError = 'Resource not found';
  static const String invalidResponse = 'Invalid response from server';
  static const String noInternetError = 'No internet connection available';
  static const String rateLimitError = 'Too many requests. Please wait before retrying.';
}

/// HTTP headers
class HttpHeaders {
  static const Map<String, String> jsonHeaders = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };
}
