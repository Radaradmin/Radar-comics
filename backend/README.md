# Radar Comics Backend

Backend inicial de Radar Comics.

## Qué hace ahora

- Arranca una API con FastAPI.
- Expone `GET /` para comprobar estado.
- Expone `GET /radar` con primeras oportunidades demo.
- Deja preparado el contrato que usará Flutter.

## Cómo probarlo en local

```bash
cd backend
python -m venv .venv
.venv\Scripts\activate
pip install -r requirements.txt
uvicorn app.main:app --reload
```

Después abrir:

- http://127.0.0.1:8000
- http://127.0.0.1:8000/radar
- http://127.0.0.1:8000/docs

## Siguiente paso

Conectar el primer crawler real para sustituir los datos demo.
