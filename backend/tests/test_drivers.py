"""Drivers API: list, create, update, delete (fixtures in `conftest.py`)."""


def test_create_then_list(client):
    created = client.post("/api/v1/drivers", json={"name": " Batyr ", "phone": "+993 61 000000"})
    assert created.status_code == 201
    assert created.json()["name"] == "Batyr"
    assert created.json()["status"] == "active"
    assert [d["name"] for d in client.get("/api/v1/drivers").json()] == ["Batyr"]


def test_blank_name_or_phone_is_422(client):
    assert client.post("/api/v1/drivers", json={"name": " ", "phone": "1"}).status_code == 422
    assert client.post("/api/v1/drivers", json={"name": "A"}).status_code == 422


def test_patch_changes_only_sent_fields(client):
    driver_id = client.post("/api/v1/drivers", json={"name": "Batyr", "phone": "1"}).json()["id"]
    patched = client.patch(f"/api/v1/drivers/{driver_id}", json={"status": "inactive"}).json()
    assert (patched["name"], patched["phone"], patched["status"]) == ("Batyr", "1", "inactive")


def test_delete_then_404(client):
    driver_id = client.post("/api/v1/drivers", json={"name": "Batyr", "phone": "1"}).json()["id"]
    assert client.delete(f"/api/v1/drivers/{driver_id}").status_code == 204
    assert client.get("/api/v1/drivers").json() == []
    assert client.delete(f"/api/v1/drivers/{driver_id}").status_code == 404
    assert client.patch(f"/api/v1/drivers/{driver_id}", json={"name": "X"}).status_code == 404
