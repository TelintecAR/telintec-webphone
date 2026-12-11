#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
[[ $EUID -eq 0 ]] || { echo 'Ejecutar como root'; exit 1; }
[[ -t 0 ]] || { echo 'Ejecutar desde una consola interactiva'; exit 1; }
echo 'TELINTEC WebPhone v0.5.3 — Instalador interactivo'
printf 'Directorio de instalación [/var/www/html/phone]: '
IFS= read -r TARGET
TARGET=${TARGET:-/var/www/html/phone}
[[ $TARGET =~ ^/([A-Za-z0-9_-]+/)*[A-Za-z0-9_-]+$ ]] || { echo 'Ruta absoluta inválida'; exit 1; }
PARENT=$(dirname "$TARGET")
[[ -d "$PARENT" && ! -e "$TARGET" && ! -L "$TARGET" ]] || { echo 'Directorio padre ausente o destino existente. No se sobrescribe.'; exit 1; }
# Staging fuera de la raíz pública cuando se usa la ruta estándar.
TMP=$(mktemp -d "$(dirname "$PARENT")/.webphone-stage.XXXXXXXX")
trap 'rm -rf -- "$TMP"' EXIT
cp -a phone/. "$TMP/"
bash scripts/configure.sh "$TMP/config.js"
# Descargar siempre desde la distribución oficial; no desactivar TLS.
curl -fL --connect-timeout 15 --max-time 120 https://jssip.net/download/releases/jssip-3.10.0.min.js -o "$TMP/jssip.min.js"
[[ -s "$TMP/jssip.min.js" ]]
find "$TMP" -type d -exec chmod 0755 {} +
find "$TMP" -type f -exec chmod 0644 {} +
mv -T -n "$TMP" "$TARGET"
[[ ! -d "$TMP" ]] || { echo 'Destino apareció durante instalación'; exit 1; }
if command -v restorecon >/dev/null; then restorecon -R "$TARGET"; fi
echo "Instalado en $TARGET. Acceder por HTTPS a la URL correspondiente a tu servidor web."
echo 'No se modificaron servicios ni configuración FreePBX. Validar registro, llamadas y audio.'
