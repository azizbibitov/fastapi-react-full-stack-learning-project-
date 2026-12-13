# Build configuration

No flavours: this app has no stage or
production server, so there is nothing for a flavour to choose between.

**The default is the backend on this machine**, `http://localhost:8000/api/v1`, set in
`lib/core/app_config.dart`. `config/local.json` holds the same value and is the file to pass when
running against a local backend:

```bash
fvm flutter run --dart-define-from-file=config/local.json
```

These are build-time values, not runtime config: `String.fromEnvironment` is resolved by the
compiler, so what a build points at is fixed when it is built. That is the reason for this rather
than a `.env` file — a `.env` needs a runtime loader and ships as a bundled asset, which is the
wrong shape for a value that must be baked in.

**Nothing secret belongs here.** These files are committed, so they hold only what is already
public: a hostname. Anything with a credential in it must be passed by CI from a secret, never
added to this directory.

## Android

The emulator is a VM with its own loopback, so `localhost` there is the emulator
itself. `config/local.json` works on the iOS simulator, which shares the host
network stack; for the Android emulator use `10.0.2.2`:

```bash
fvm flutter run --dart-define=DRIVERS_API_BASE_URL=http://10.0.2.2:8000/api/v1
```

## A real phone

A phone on the same Wi-Fi reaches the Mac by its network address, and the backend must listen on
`0.0.0.0` (see `backend/src/drivers_app/main.py`):

```bash
fvm flutter run --dart-define=DRIVERS_API_BASE_URL=http://<mac-ip>:8000/api/v1
```
