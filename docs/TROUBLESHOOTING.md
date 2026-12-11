# Diagnóstico y aceptación

- HTTP 400 / no protocols out of sip supported: comprobar modo HTTPWEBSOCKETMODE y websocket_enabled para el driver usado.
- HTTPS correcto pero sin registro: comprobar ruta WSS, certificado, ACL, usuario y contraseña. Una prueba de upgrade WebSocket debe responder HTTP 101 con subprotocolo sip.
- Can't provide secure audio requested in SDP offer: verificar DTLS efectivo en el interno, res_srtp, AVPF, ICE y RTCP Mux.
- Sin audio: comprobar permisos de micrófono, RTP, NAT, ICE y necesidad de STUN/TURN. No desactivar cifrado para solucionar el problema.
- Aviso Via nm: revisar señalización antes de atribuirle el fallo de llamada.
- Favicon antiguo: refrescar caché del navegador.

## Pruebas por PBX

- [ ] Registro SIP y reconexión
- [ ] Eco *43 si está habilitado, audio bidireccional
- [ ] Entrantes, salientes internas y externas
- [ ] DTMF, mute y hold
- [ ] Historial y remarcación
- [ ] DND rechaza entrantes SIP 486 sin perder registro, permite salientes
- [ ] Logo y favicon, móvil y escritorio
- [ ] Verificación de controles de seguridad
