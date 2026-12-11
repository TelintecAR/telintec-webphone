// Configuración pública: nunca incluir contraseñas SIP ni credenciales TURN permanentes.
// Perfil estándar: requiere HTTPS, WSS 8089 y prefijo /asterisk en la PBX.
window.WEBPHONE_CONFIG = Object.freeze({
  sipDomain: window.location.hostname,
  websocket: `wss://${window.location.hostname}:8089/asterisk/ws`,
  iceServers: []
});
// Para otras rutas o proxy inverso, adaptar websocket antes de desplegar.
