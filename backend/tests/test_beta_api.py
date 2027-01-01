import pytest
from fastapi.testclient import TestClient

from app.api import beta as beta_module
from app.main import app

client = TestClient(app)


@pytest.fixture(autouse=True)
def isolated_database(tmp_path, monkeypatch):
    monkeypatch.setattr(beta_module, "DB_PATH", tmp_path / "radar-test.sqlite3")


def test_health_endpoint():
    response = client.get("/")
    assert response.status_code == 200
    assert response.json()["version"] == "1.0.0-beta.1"


def test_sources_status_is_honest():
    response = client.get("/v1/sources/status")
    assert response.status_code == 200
    assert response.json()["mode"] == "manual_curation"
    assert response.json()["connectors"] == []


def test_opportunities_starts_empty():
    response = client.get("/v1/opportunities")
    assert response.status_code == 200
    assert response.json() == []


def test_create_and_filter_opportunity():
    payload = {
        "title": "Comic de prueba",
        "issue": "#1",
        "publisher": "Editorial Demo",
        "artist": "Artista Demo",
        "store": "Tienda USA",
        "variant": "Virgin foil",
        "price": 25.0,
        "currency": "USD",
        "availability": "En stock según la página",
        "source_url": "https://example.org/comic-1",
        "source_name": "Página oficial de la tienda",
        "checked_at": "2027-01-01T10:00:00+00:00",
        "status": "pending_review",
        "notes": "Registro de prueba",
    }
    created = client.post("/v1/opportunities", json=payload)
    assert created.status_code == 201
    assert created.json()["title"] == "Comic de prueba"
    assert created.json()["status"] == "pending_review"

    filtered = client.get("/v1/opportunities", params={"q": "Virgin"})
    assert filtered.status_code == 200
    assert len(filtered.json()) == 1
    assert filtered.json()[0]["store"] == "Tienda USA"


def test_price_requires_currency():
    payload = {
        "title": "Comic sin moneda",
        "publisher": "Editorial Demo",
        "store": "Tienda USA",
        "price": 20,
        "source_url": "https://example.org/comic",
        "source_name": "Página oficial",
        "checked_at": "2027-01-01T10:00:00+00:00",
    }
    response = client.post("/v1/opportunities", json=payload)
    assert response.status_code == 422
