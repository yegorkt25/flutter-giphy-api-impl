abstract final class GiphyEndpoints {
  static const String baseUrl = 'https://api.giphy.com/v1';

  static const String trending = '/gifs/trending';
  static const String search = '/gifs/search';
  static const String gifById = '/gifs';
  static const String categories = '/gifs/categories';
  static const String autocomplete = '/gifs/search/tags';
  static const String trendingSearches = '/trending/searches';

  static String relatedTags(String term) => '/tags/related/$term';

  static String singleGif(String id) => '/gifs/$id';
}
