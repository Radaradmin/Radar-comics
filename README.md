# Radar Comics — Beta 1.0

Radar Comics es una herramienta de descubrimiento e inteligencia del mercado del cómic.

**Principio del producto:** Radar Comics descubre; el usuario decide.

## Alcance de Beta 1.0

La navegación objetivo tiene cinco secciones: **Radar, Buscar, Watchlist, Radar Live y Perfil**.

La beta muestra hechos observables: exclusivas, ratios, artistas, editoriales, tiendas, precio publicado, disponibilidad declarada, preventas, agotados, firmas, fechas y cambios detectados.

Quedan fuera de Beta 1.0:
- Puntuaciones predictivas o Radar Score.
- Recomendaciones de compra o venta.
- Valoraciones estimadas de colecciones.
- La sección Mi Colección.

La IA, si se activa, solo podrá resumir datos objetivos y sus fuentes.

## Estado de los datos

El backend incluido ahora ofrece un contrato API inicial y registros de demostración (is_demo: true). No deben interpretarse como inventario, precios ni alertas reales. La conexión de fuentes y la validación de disponibilidad son trabajo pendiente.

## Backend local

Requisitos: Python 3.11 o superior.

    cd backend
    python -m pip install -r requirements.txt
    python -m uvicorn app.main:app --reload

- Salud: http://127.0.0.1:8000/health
- Radar Beta API: http://127.0.0.1:8000/api/v1/radar
- Documentación: http://127.0.0.1:8000/docs

## Aplicación Flutter

La carpeta lib/ conserva el prototipo visual Flutter previo. Todavía utiliza navegación y modelos antiguos con datos demo; no está conectada al contrato API Beta 1.0. La adaptación de la app móvil/web y sus pruebas es el siguiente bloque de integración.

## Hitos para abrir la beta a usuarios

1. Integrar Flutter con GET /api/v1/radar y estados de carga/error/vacío.
2. Implementar Buscar, Watchlist, Radar Live y Perfil según el alcance aprobado.
3. Conectar fuentes autorizadas y registrar fuente, fecha y cambios observados.
4. Añadir autenticación, persistencia, alertas y controles de privacidad.
5. Ejecutar pruebas automatizadas y una prueba de despliegue antes de invitar betatesters.
