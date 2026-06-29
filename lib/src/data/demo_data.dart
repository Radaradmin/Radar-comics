import '../models/artist.dart';
import '../models/opportunity.dart';
import '../models/store_profile.dart';

const demoOpportunities = [
  Opportunity(
    id: 'op-001',
    title: 'Shadow Forge #1',
    subtitle: 'USA Store Exclusive',
    type: OpportunityType.exclusive,
    store: 'Atomic Cover Shop',
    artist: 'Alex Nova',
    price: 39.99,
    currency: 'USD',
    stock: 17,
    radarScore: 98,
    badges: ['HOT', 'LOW STOCK', 'EXCLUSIVE'],
    reasons: [
      'Exclusiva USA',
      'Stock bajo',
      'Enlace oficial disponible',
    ],
    officialUrl: 'https://example.com/shadow-forge',
  ),
  Opportunity(
    id: 'op-002',
    title: 'Neon Widow #2',
    subtitle: 'Signed Variant',
    type: OpportunityType.signed,
    store: 'Signature Vault',
    artist: 'Mira Stone',
    price: 149.99,
    currency: 'USD',
    stock: 8,
    radarScore: 94,
    badges: ['SIGNED', 'HOT', 'LIMITED'],
    reasons: [
      'Edición firmada',
      'Muy pocas unidades',
      'Alta demanda del artista',
    ],
    officialUrl: 'https://example.com/neon-widow',
  ),
  Opportunity(
    id: 'op-003',
    title: 'Aria West Commissions',
    subtitle: 'Commissions Open',
    type: OpportunityType.commission,
    store: 'Artist Direct',
    artist: 'Aria West',
    price: 250,
    currency: 'USD',
    stock: 5,
    radarScore: 91,
    badges: ['COMMISSIONS', 'OPEN'],
    reasons: [
      'Commissions abiertas',
      'Plazas limitadas',
      'Contacto directo con artista',
    ],
    officialUrl: 'https://example.com/aria-west',
  ),
];

const demoArtists = [
  ArtistProfile(
    name: 'Alex Nova',
    status: 'New exclusive detected',
    description: 'Portadista con varias exclusivas activas.',
    badges: ['EXCLUSIVE', 'HOT'],
  ),
  ArtistProfile(
    name: 'Mira Stone',
    status: 'Signing active',
    description: 'Firma limitada y variantes firmadas.',
    badges: ['SIGNED', 'EVENT'],
  ),
  ArtistProfile(
    name: 'Aria West',
    status: 'Commissions open',
    description: 'Encargos abiertos durante tiempo limitado.',
    badges: ['COMMISSIONS', 'OPEN'],
  ),
];

const demoStores = [
  StoreProfile(
    name: 'Atomic Cover Shop',
    country: 'USA',
    description: 'Exclusivas USA, preventas y variantes limitadas.',
    badges: ['EXCLUSIVES', 'USA'],
  ),
  StoreProfile(
    name: 'Signature Vault',
    country: 'USA',
    description: 'Firmas, ediciones especiales y bundles.',
    badges: ['SIGNED', 'CGC'],
  ),
  StoreProfile(
    name: 'Artist Direct',
    country: 'USA',
    description: 'Commissions y original art directo de artistas.',
    badges: ['ARTISTS', 'ORIGINAL ART'],
  ),
];
