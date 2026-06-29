# Comic Radar Flutter App v0.1

Primera base real de la app multiplataforma de Comic Radar.

## Plataformas objetivo

- iPhone / iPad
- Android
- Windows
- Web

## Qué incluye

- Una sola base de código Flutter.
- Navegación principal:
  - Radar
  - Hot
  - Artists
  - Stores
  - Following
- Identidad visual tipo cómic:
  - viñetas
  - colores vivos
  - bordes gruesos
  - badges tipo cómic
- Datos demo preparados para conectarse al backend/Radar Engine.
- Estructura preparada para crecer.

## Cómo ejecutarlo

1. Instalar Flutter:
   https://docs.flutter.dev/get-started/install

2. Entrar en la carpeta:

```bash
cd comic_radar_app
```

3. Descargar dependencias:

```bash
flutter pub get
```

4. Ejecutar en web:

```bash
flutter run -d chrome
```

5. Ejecutar en Windows:

```bash
flutter run -d windows
```

6. Ejecutar en Android/iPhone:

```bash
flutter devices
flutter run -d <device_id>
```

## Próximo paso

Conectar esta app al backend real:

- GET /opportunities
- GET /artists
- GET /stores
- POST /alerts
