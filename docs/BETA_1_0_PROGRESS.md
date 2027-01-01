# Beta 1.0 — avance técnico inicial

## Implementado en la rama beta-1.0
- Alcance de producto y criterios de aceptación documentados.
- Registro API de oportunidades con SQLite.
- Campos de procedencia: tienda, URL de origen, fuente y fecha de comprobación.
- Estados explícitos: verified, pending_review, unavailable, historical.
- Validación: precio requiere moneda; fecha de comprobación debe incluir zona horaria; URL debe ser HTTP(S) válida.
- Filtros API por texto, estado, tienda y artista.
- Endpoint de estado de fuentes que informa claramente que todavía no hay conectores reales activos.
- Tests iniciales para salud, estado de fuentes y estado vacío.
- Dependencias de test añadidas.

## Endpoints beta
- `GET /` — salud y versión.
- `GET /v1/opportunities` — lista y filtros.
- `POST /v1/opportunities` — alta manual de oportunidad.
- `GET /v1/opportunities/{id}` — ficha.
- `GET /v1/sources/status` — estado real de conectores.

Documentación interactiva FastAPI: `/docs`.

## Limitaciones conocidas
- No hay todavía conectores de tiendas activos; no se deben interpretar registros como resultados de un rastreo automático.
- El alta manual aún no tiene autenticación. Mantener el backend en entorno local/de pruebas; no exponerlo públicamente.
- La persistencia inicial usa SQLite local.
- El endpoint heredado `/radar` conserva fixtures antiguos por compatibilidad y está etiquetado como legado/demo. No usarlo como fuente de oportunidades reales.
- No se ha ejecutado la suite en un entorno de CI en esta sesión; tests añadidos pero pendientes de ejecución.

## Siguiente trabajo
1. Proteger el alta manual y configurar CORS por entorno.
2. Conectar Flutter al endpoint `/v1/opportunities`.
3. Implementar búsqueda y filtros en la interfaz.
4. Evaluar tiendas USA una a una y elegir la primera fuente permitida.
5. Añadir tests de alta, validación, filtros y persistencia.
