import 'package:giphy_client/giphy_client.dart';
import 'package:test/test.dart';

import '../helpers/fixture_reader.dart';

void main() {
  group('Gif', () {
    test('fromJson parses fixture with snake_case fields', () {
      final json = loadJson('gif_minimal.json');
      final gif = Gif.fromJson(json);

      expect(gif.id, 'abc123');
      expect(gif.title, 'Test GIF');
      expect(gif.type, 'gif');
      expect(gif.slug, 'test-gif');
      expect(gif.bitlyUrl, 'https://gph.is/abc');
      expect(gif.rating, 'g');
      expect(gif.isLowContrast, isFalse);
      expect(
        gif.images?.fixedHeight?.url,
        'https://media.giphy.com/fixed_height.gif',
      );
    });
  });
}
