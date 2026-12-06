# Escritos — APK 100% Offline con Capacitor y GitHub Actions

Proyecto configurado para compilar **`Escritos.apk`** en GitHub Actions con operación **100% sin conexión (offline)** y soporte nativo en Android para **Descargar JSON** (`@capacitor/filesystem`) y **Compartir JSON** (`@capacitor/share`).

## Estructura del paquete

- `www/index.html` — Aplicación web enlazada exclusivamente a scripts locales en `./vendor/`.
- `www/vendor/` — Carpeta donde se alojan `tailwindcss.js`, `react.production.min.js`, `react-dom.production.min.js` y `babel.min.js` (GitHub Actions los descarga y empaqueta dentro del APK automáticamente antes de `npx cap sync android`).
- `descargar-cdn.sh` / `descargar-cdn.bat` — Scripts opcionales por si deseas poblar `www/vendor/` localmente en tu PC.
- `capacitor.config.json` — Configuración de Capacitor (`appName`: `Escritos`, `appId`: `com.escritos.app`).
- `package.json` — Incluye `@capacitor/core`, `@capacitor/android`, `@capacitor/filesystem`, `@capacitor/share` y `@capacitor/assets`.
- `assets/` — Iconos (`1024x1024`) y pantallas de inicio (`2732x2732`).
- `.github/workflows/build-apk.yml` — Workflow de GitHub Actions que descarga las librerías locales, configura Android y genera `Escritos.apk`.
