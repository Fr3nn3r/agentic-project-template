"""Tests for health and version endpoints."""

from fastapi.testclient import TestClient

from myapp.api.main import app

client = TestClient(app)


class TestHealthEndpoint:
    def test_health_returns_healthy(self):
        response = client.get("/api/health")
        assert response.status_code == 200
        data = response.json()
        assert data["status"] == "healthy"


class TestVersionEndpoint:
    def test_version_returns_version_info(self):
        response = client.get("/api/version")
        assert response.status_code == 200
        data = response.json()
        assert "version" in data
        assert "display" in data
        assert data["display"].startswith("v")
