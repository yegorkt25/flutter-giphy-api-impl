import 'package:giphy_client/giphy_client.dart';
import 'package:test/test.dart';

void main() {
  group('GifImages', () {
    test('fromJson with null returns empty renditions', () {
      final images = GifImages.fromJson(null);

      expect(images.original, isNull);
      expect(images.fixedHeight, isNull);
      expect(images.fixedWidth, isNull);
    });

    test('fromJson maps partial renditions with snake_case keys', () {
      final images = GifImages.fromJson({
        'fixed_height': {
          'url': 'https://example.com/fixed.gif',
          'width': '200',
          'height': '200',
          'size': '1000',
        },
        'preview_gif': {
          'url': 'https://example.com/preview.gif',
        },
      });

      expect(images.fixedHeight?.url, 'https://example.com/fixed.gif');
      expect(images.fixedHeight?.width, '200');
      expect(images.previewGif?.url, 'https://example.com/preview.gif');
      expect(images.original?.url, isNull);
    });
  });

  group('GifImageRendition', () {
    test('fromJson with null returns empty rendition', () {
      final rendition = GifImageRendition.fromJson(null);

      expect(rendition.url, isNull);
    });
  });
}
