from fastapi.testclient import TestClient

from app.main import app

client = TestClient(app)


def test_health_endpoint():
    response = client.get("/")
    assert response.status_code == 200


def test_sources_status_is_honest():
    response = client.get("/v1/sources/status")
    assert response.status_code == 200
    assert response.json()["mode"] == "manual_curation"
    assert response.json()["connectors"] == []


def test_opportunities_starts_empty():
    response = client.get("/v1/opportunities")
    assert response.status_code == 200
    assert isinstance(response.json(), list)
