# drivers-app

One table (drivers: name, phone, status) with list, add, toggle status and delete:
FastAPI + SQLModel + Postgres; React + Vite + react-query + axios + sonner + Tailwind; Flutter (http).

    cd backend && .venv/bin/uvicorn drivers_app.main:app --app-dir src --host 0.0.0.0 --port 8000 --reload
    cd web && npm run dev    # http://localhost:5173, phone: http://<mac-ip>:5173
    cd mobile/drivers_app && fvm flutter run --dart-define=API_BASE_URL=http://<mac-ip>:8000/api/v1

Tests: `cd backend && .venv/bin/python -m pytest -q` (Postgres database `drivers_app_test`).

Reading order: backend/src/drivers_app/main.py → drivers/router.py → utils.py → schemas.py/models.py;
web/src/main.tsx → features/Drivers/pages/DriversPage.tsx → features/Drivers/api/drivers.ts;
mobile lib/main.dart → features/drivers/drivers_screen.dart → drivers_controller.dart → data/drivers_api.dart → data/api_client.dart.
