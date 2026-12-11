#!/usr/bin/env bash
# Genera exclusivamente configuración pública; no requiere root.
set -euo pipefail
export LC_ALL=C
[[ $# -eq 1 ]] || { echo 'Uso: configure.sh ARCHIVO_CONFIG_JS' >&2; exit 1; }
OUT=$1
host_ok() {
  local h=$1 label
  [[ ${#h} -le 253 && $h =~ ^[A-Za-z0-9.-]+$ && $h != .* && $h != *. && $h != *..* ]] || return 1
  local IFS=.
  for label in $h; do [[ $label =~ ^[A-Za-z0-9]([A-Za-z0-9-]{0,61}[A-Za-z0-9])?$ ]] || return 1; done
  if [[ $h =~ ^[0-9.]+$ ]]; then
    [[ $h =~ ^([0-9]{1,3}\.){3}[0-9]{1,3}$ ]] || return 1
    for label in $h; do [[ $label == 0 || $label != 0* ]] && (( 10#$label <= 255 )) || return 1; done
  fi
}
ask() { local prompt=$1 default=$2; shift 2; while :; do printf '%s [%s]: ' "$prompt" "$default" >&2; IFS= read -r VALUE || { echo 'Entrada cancelada' >&2; exit 1; }; VALUE=${VALUE:-$default}; if "$@" "$VALUE"; then return; fi; echo 'Valor inválido. Volvé a intentarlo.' >&2; done; }
optional_host() { [[ $1 == auto ]] || host_ok "$1"; }
port_ok() { [[ $1 =~ ^[1-9][0-9]{0,4}$ ]] && (( $1 <= 65535 )); }
path_ok() { [[ $1 =~ ^/[A-Za-z0-9._~/-]*$ && $1 != //* && $1 != *//* && $1 != */../* && $1 != */.. && $1 != */./* && $1 != */. ]]; }
stun_ok() { [[ $1 == ninguno ]] && return 0; local s=$1 h p; [[ $s =~ ^stun:([A-Za-z0-9.-]+):([0-9]+)$ ]] || return 1; h=${BASH_REMATCH[1]}; p=${BASH_REMATCH[2]}; host_ok "$h" && port_ok "$p"; }
ask 'Dominio SIP o IPv4 (sin https://; auto = hostname del navegador)' auto optional_host; SIP=$VALUE
ask 'Host WSS (auto = hostname del navegador)' "$SIP" optional_host; WS=$VALUE
ask 'Puerto WSS' 8089 port_ok; PORT=$VALUE
ask 'Ruta WebSocket' /asterisk/ws path_ok; ROUTE=$VALUE
ask 'STUN opcional (stun:host:puerto o ninguno)' ninguno stun_ok; STUN=$VALUE
printf '\nSIP: %s\nWSS: %s:%s%s\nSTUN: %s\n' "$SIP" "$WS" "$PORT" "$ROUTE" "$STUN" >&2
printf '¿Confirmar configuración? [s/N]: ' >&2
IFS= read -r CONFIRM || exit 1
[[ $CONFIRM == s || $CONFIRM == S ]] || { echo 'Cancelado' >&2; exit 1; }
SIP_JS="'$SIP'"; [[ $SIP != auto ]] || SIP_JS='window.location.hostname'
WS_JS="'$WS'"; [[ $WS != auto ]] || WS_JS='window.location.hostname'
ICE='[]'; [[ $STUN == ninguno ]] || ICE="[{ urls: '$STUN' }]"
cat > "$OUT" <<CONFIG
// Configuración pública generada por TELINTEC WebPhone. No incluir secretos.
window.WEBPHONE_CONFIG = Object.freeze({
  sipDomain: $SIP_JS,
  websocket: 'wss://' + $WS_JS + ':$PORT$ROUTE',
  iceServers: $ICE
});
CONFIG
