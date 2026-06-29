# Decisiones técnicas

## 1. Monorepo privado
Elegimos un único repositorio privado `radar-comics` para backend, crawler, Atlas, Flutter y documentación. Es mejor para una beta temprana porque evita duplicar configuración y facilita avanzar con commits pequeños.

## 2. API primero
Antes de construir muchas pantallas, la prioridad es que el backend produzca oportunidades reales. Flutter consumirá la API cuando el pipeline ya devuelva datos útiles.

## 3. Fuentes responsables
No se hará scraping agresivo. El orden correcto es:

1. APIs oficiales si existen.
2. Feeds públicos.
3. Páginas permitidas por robots/términos.
4. Scraping limitado con rate limit.

## 4. Atlas antes de crecer
No añadiremos 50 fuentes sin normalización. Primero una fuente bien hecha, después duplicados y scoring.
