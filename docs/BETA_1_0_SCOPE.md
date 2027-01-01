# Radar Comics — Beta funcional 1.0

## Objetivo
Entregar una aplicación privada y utilizable para localizar, consultar y organizar exclusivas de cómics USA. La beta prioriza trazabilidad y exactitud frente a volumen.

## Decisiones de producto confirmadas
- No mostrar puntuaciones, rankings ni recomendaciones automáticas en esta beta.
- No presentar datos de ejemplo como oportunidades reales.
- Cada registro debe distinguir claramente: verificado, pendiente de verificación, no disponible y dato histórico.
- Toda oportunidad real debe conservar fuente, URL directa, fecha/hora de comprobación y evidencia disponible.
- Separar precio anunciado de precio de venta completada. Nunca inferir una venta a partir de un anuncio.
- No afirmar tirada/cantidad impresa sin fuente documental.
- Prioridad inicial: exclusivas USA y variantes de tiendas; filtros por editorial, autor, tienda, formato/variante y disponibilidad.
- Enlaces a la tienda original; indicar moneda y si el precio excluye envío/impuestos cuando se conozca.

## Alcance funcional mínimo
1. Radar: listado de oportunidades verificadas y pendientes, con filtros y búsqueda.
2. Ficha: título, número, editorial, autores, tienda, variante, precio anunciado, estado, fuente, enlace y última comprobación.
3. Tiendas: directorio de tiendas monitorizadas y estado del conector.
4. Autores: fichas y filtro por autores seguidos.
5. Seguimiento: lista personal de cómics/autores/tiendas guardados.
6. Administración de fuentes: conectores, última ejecución, resultado y errores.
7. Actualización manual y registro de cambios.
8. Diseño adaptable escritorio/móvil.

## Fuera de alcance de Beta 1.0
- Valoraciones, puntuaciones de inversión o recomendaciones de compra.
- Predicción de revalorización.
- Afirmaciones automáticas sobre rareza o tiradas no documentadas.
- Scraping que incumpla términos, robots o límites de acceso.
- Compra automática o almacenamiento de credenciales de tiendas.

## Modelo de verificación
Campos obligatorios para una oportunidad: identificador, título, número (si aplica), editorial, tienda, URL de origen, tipo de variante, precio y moneda (si se publican), estado de disponibilidad, estado de verificación, fecha de comprobación y fuente.
Estados: `verified`, `pending_review`, `unavailable`, `historical`.
La verificación exige que la fuente respalde el dato concreto. La fecha de consulta no equivale a garantía de disponibilidad futura.

## Criterios de aceptación
- La app arranca y navega por sus secciones principales.
- Radar consume la API, no una lista local hardcodeada.
- La API distingue datos reales de fixtures de desarrollo.
- Búsqueda y filtros funcionan.
- Cada ficha muestra fuente y fecha de comprobación.
- No existe score ni etiqueta automática de recomendación.
- Errores de fuente y ausencia de resultados se muestran sin inventar datos.
- Tests para validación de modelo, filtros y endpoints.
- README documenta ejecución local y limitaciones.

## Secuencia de construcción
A. Auditoría y consolidación de la base existente.
B. Modelo de datos y API con procedencia/verificación.
C. Primer conector permitido y validado, sin scraping agresivo.
D. Flutter conectado a API, búsqueda y filtros.
E. Seguimiento, directorio y pruebas.
F. Prueba integral y guía de instalación.

## Riesgos / bloqueos
- No se conectará una tienda hasta comprobar que su API/feed/página permite el acceso automatizado.
- Los conectores requieren pruebas y control de frecuencia.
- Los datos de demo actuales son ficticios y no deben publicarse como datos reales.
