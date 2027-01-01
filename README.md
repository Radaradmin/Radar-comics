# RADAR CÓMICS — Beta 1.0

Primera versión de trabajo de la aplicación multiplataforma Flutter y su API FastAPI.

## Qué puedes utilizar ya

- Aplicación Flutter con navegación Radar / Hot / Artists / Stores / Following.
- Pantalla Radar conectada a la API Beta 1.0.
- Búsqueda por título, editorial y variante.
- Filtro por estado de verificación.
- Registro manual de cómics con fuente original, tienda, precio anunciado, moneda, variante y notas.
- Los registros nuevos se guardan como **Pendiente de revisión**.
- Cada ficha muestra fuente, enlace original y fecha/hora de comprobación.
- No se muestran datos demo como oportunidades reales en el Radar Beta.

## Requisitos

- Python 3.11 o superior.
- Flutter estable (Dart 3.3+).
- Chrome para probar la versión web.

## Instalación rápida en Windows

También puedes ejecutar `scripts/windows/instalar.bat` y después `scripts/windows/iniciar.bat`. Estos scripts requieren Git, Python 3.11+ y Flutter instalados y disponibles en PATH. La instalación descarga dependencias y el inicio abre la API local y Flutter Web en Chrome.

## 1. Arrancar la API (Windows PowerShell)

Desde la carpeta del repositorio:

```powershell
cd backend
python -m venv .venv
.\.venv\Scripts\Activate.ps1
pip install -r requirements.txt
uvicorn app.main:app --reload --host 127.0.0.1 --port 8000
```

Comprueba que responde:
- http://127.0.0.1:8000/
- http://127.0.0.1:8000/docs
- http://127.0.0.1:8000/v1/sources/status

La API guarda los datos en `backend/radar_beta.sqlite3`.

## 2. Arrancar la aplicación Flutter

Abre una segunda terminal en la carpeta raíz del repositorio:

```powershell
flutter pub get
flutter run -d chrome --dart-define=RADAR_API_URL=http://127.0.0.1:8000
```

**Esta beta se ejecuta únicamente en el mismo ordenador.** El servidor se inicia ligado a `127.0.0.1` y no tiene autenticación. No cambies el host a `0.0.0.0` ni abras el puerto 8000 en el router o firewall para acceder desde otros dispositivos. El acceso desde móvil u otro ordenador se habilitará cuando exista autenticación y una configuración segura de red.

## 3. Registrar el primer cómic

1. Abre Radar Cómics.
2. Pulsa **Añadir cómic**.
3. Completa título, editorial, tienda, nombre de la fuente y URL original.
4. Añade precio y moneda solo si aparecen en la fuente.
5. Guarda. El registro queda como **Pendiente de revisión**.
6. Revisa la ficha y abre el enlace original para contrastar la información.

## Endpoints

- `GET /` — estado de la API.
- `GET /v1/opportunities` — lista y filtros.
- `POST /v1/opportunities` — alta manual.
- `GET /v1/opportunities/{id}` — ficha.
- `GET /v1/sources/status` — estado de conectores.

## Importante: limitaciones de esta beta

- Todavía no hay conectores automáticos de tiendas USA.
- La carga de oportunidades es manual.
- El alta manual no tiene autenticación. **No expongas esta API a Internet ni la publiques en un servidor accesible públicamente.** Está pensada para pruebas locales.
- La disponibilidad puede cambiar después de la comprobación; la fecha se muestra para dar contexto.
- Precio anunciado no significa precio de venta completada.
- La app conserva otras secciones heredadas que todavía usan datos de demostración. La sección Radar es la conectada al registro Beta 1.0.

## Comprobaciones automáticas

GitHub Actions ejecuta Flutter analyze/tests y los tests del backend en cada push a `beta-1.0` y `main`.

## Próximos hitos

1. Ejecutar y corregir las comprobaciones automáticas.
2. Añadir autenticación antes de cualquier despliegue compartido.
3. Evaluar y conectar la primera tienda USA con un método permitido.
4. Convertir las secciones Stores y Artists en directorios conectados a datos reales.
5. Añadir seguimiento personal y alertas.
