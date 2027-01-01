import 'package:flutter_test/flutter_test.dart';
import 'package:comic_radar_app/src/data/beta_api.dart';

void main() {
  test('parses a verified opportunity without inventing optional fields', () {
    final item = BetaOpportunity.fromJson({
      'id': 7,
      'title': 'Amazing Spider-Man',
      'issue': '#1',
      'publisher': 'Marvel',
      'artist': 'Artist Name',
      'store': 'USA Comic Shop',
      'variant': 'Virgin foil',
      'price': 19.99,
      'currency': 'USD',
      'availability': 'Listed as in stock',
      'source_url': 'https://example.org/item',
      'source_name': 'Official store page',
      'checked_at': '2027-01-01T10:00:00+00:00',
      'status': 'verified',
      'notes': null,
    });

    expect(item.id, 7);
    expect(item.title, 'Amazing Spider-Man');
    expect(item.status, 'verified');
    expect(item.price, 19.99);
    expect(item.sourceUrl, 'https://example.org/item');
    expect(item.notes, isNull);
  });
}
