/// A background photo with its attribution
/// (shown as "© autor: X, źródło: Y" like the original's Flickr credit).
class BackgroundPhoto {
  const BackgroundPhoto({
    required this.url,
    required this.author,
    required this.source,
    this.pageUrl,
    this.license,
    this.query,
  });

  final String url;
  final String author;
  final String source; // "flickr", "wikimedia"
  final String? pageUrl;
  final String? license;
  final String? query;

  Map<String, dynamic> toJson() => {
        'url': url,
        'author': author,
        'source': source,
        'page': pageUrl,
        'license': license,
        'query': query,
      };

  factory BackgroundPhoto.fromJson(Map<String, dynamic> j) => BackgroundPhoto(
        url: j['url'] as String,
        author: j['author'] as String,
        source: j['source'] as String,
        pageUrl: j['page'] as String?,
        license: j['license'] as String?,
        query: j['query'] as String?,
      );
}
