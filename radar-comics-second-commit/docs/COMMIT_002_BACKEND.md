# Commit 002 — Backend base + Radar Engine

Objetivo: añadir el backend base sin tocar todavía la app Flutter subida en la raíz.

## Qué añade

- `backend/`: API FastAPI.
- `backend/app/sources/`: primera fuente demo controlada.
- `backend/app/normalizer/atlas.py`: normalizador Atlas inicial.
- `backend/app/scoring/crs.py`: Comic Radar Score inicial.
- `backend/app/api/radar.py`: endpoint `/radar/opportunities`.
- `scripts/`: scripts para arrancar backend.
- `.github/workflows/backend.yml`: comprobación automática básica.

## Cómo probar en Windows

```powershell
cd backend
python -m venv .venv
.\.venv\Scripts\Activate.ps1
pip install -r requirements.txt
uvicorn app.main:app --reload
```

Después abre:

```text
http://127.0.0.1:8000/health
http://127.0.0.1:8000/radar/opportunities
```

## Siguiente commit

Reorganizar Flutter en `apps/mobile` usando Git local para no romper el proyecto desde la web de GitHub.
