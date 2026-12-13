# drivers-app

One table (drivers: name, phone, status), built with: FastAPI + SQLModel + Postgres +
pydantic-settings + Alembic + the `R` error catalogue; React + Vite + react-query + axios + react-router +
sonner + Tailwind; Flutter (http, freezed DTOs, repository, FormController, go_router).

    cd backend && .venv/bin/uvicorn drivers_app.main:app --app-dir src --host 0.0.0.0 --port 8000 --reload
    cd web && npm run dev                      # http://localhost:5173, phone: http://<mac-ip>:5173
    cd mobile/drivers_app && fvm flutter run --dart-define-from-file=config/local.json   # iOS simulator; other devices: config/README.md

Migrations: `cd backend && .venv/bin/alembic upgrade head`.
Tests: `cd backend && .venv/bin/python -m pytest -q` (SQLite file `test_drivers_app.db`).

Reading order: backend/src/drivers_app/main.py → drivers/router.py → utils.py → schemas.py/models.py;
web/src/main.tsx → features/Drivers/DriversRoutes.tsx → pages/Drivers/Drivers.tsx → api/drivers.ts;
mobile lib/main.dart → app.dart → features/drivers/drivers_screen.dart → state/drivers_controller.dart → data/drivers/drivers_repository.dart → data/api/drivers_api.dart.
