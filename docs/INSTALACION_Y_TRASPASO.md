# Instalación y traspaso de Radar Cómics Beta 1.0

## Requisitos
- Windows 10/11 de 64 bits.
- Git para Windows.
- Python 3.11 o superior.
- Flutter estable (Dart 3.3 o superior).
- Google Chrome.

Instala Git, Python y Flutter desde sus páginas oficiales y comprueba que los comandos `git`, `python` y `flutter` funcionan en una terminal nueva.

## Descargar el proyecto
Clona la rama de trabajo:

```powershell
git clone --branch beta-1.0 --single-branch https://github.com/Radaradmin/Radar-comics.git
cd Radar-comics
```

## Instalar y arrancar
Ejecuta `scripts\windows\instalar.bat` una vez. Después ejecuta `scripts\windows\iniciar.bat`.

El proyecto ya incluye la carpeta `web/` necesaria para ejecutar y compilar Flutter Web. La aplicación se abrirá en Chrome. La API local responde en:
- http://127.0.0.1:8000/
- http://127.0.0.1:8000/docs
- http://127.0.0.1:8000/v1/sources/status

## Colaborar desde dos ordenadores
El código se comparte mediante GitHub, no mediante la cuenta de ChatGPT. Para enviar cambios, cada colaborador necesita una cuenta GitHub y permisos de escritura en el repositorio. Antes de empezar una sesión:

```powershell
git checkout beta-1.0
git pull --ff-only origin beta-1.0
```

Trabajad en cambios separados y subidlos mediante commits y pull requests. No compartáis contraseñas ni tokens.

## Limitaciones de esta beta
- Radar permite registrar oportunidades manualmente.
- Los registros nuevos quedan como pendientes de revisión.
- No hay conectores automáticos de tiendas USA activos.
- No hay autenticación en la API.
- No se debe publicar la API en Internet ni abrir el puerto 8000 a la red local.
- Las otras secciones heredadas pueden contener datos de demostración.
- No se considera versión validada hasta que Flutter analyze, Flutter tests, build web y pytest terminen correctamente.

## Continuidad con ChatGPT
Usa el documento de contexto para ChatGPT incluido en el paquete de traspaso externo. ChatGPT en sí no almacena ni ejecuta este proyecto: el repositorio GitHub es la fuente compartida del código.
