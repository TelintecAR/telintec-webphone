# FreePBX / Asterisk

<img width="1207" height="872" alt="image" src="https://github.com/user-attachments/assets/6a657bca-3145-4bc1-acc8-fcb3877596d8" />




## Diagnóstico (solo lectura)

```bash
asterisk -rx 'core show version'
fwconsole --version
asterisk -rx 'http show status'
asterisk -rx 'module show like chan_sip'
asterisk -rx 'module show like res_http_websocket'
asterisk -rx 'module show like res_srtp'
asterisk -rx 'rtp show settings'
asterisk -rx 'pjsip show transports'
```

Confirmar HTTPS, WSS, certificado válido, ICE y conectividad RTP. La ruta usada en FreePBX es `/asterisk/ws`, puerto 8089. Otros servidores pueden usar `/ws`. Verificar certificado con `openssl s_client -connect HOST:8089 -servername HOST -verify_hostname HOST </dev/null`.

## Chan_SIP (perfil probado en FreePBX)

Consultar `fwconsole setting HTTPWEBSOCKETMODE`. Solo si la central usa Chan_SIP para WebRTC y ningún otro servicio depende de PJSIP WSS, configurar `fwconsole setting HTTPWEBSOCKETMODE sip`. Revisar cambios pendientes y llamadas activas antes de aplicar configuración. Comprobar `websocket_enabled=true` en sip_general_additional.conf. No editar archivos generados.

Crear un interno de pruebas libre desde Applications > Extensions > Add Chan_SIP Extension. 

```ini
Configurar en Extension > Advanced
Enable AVPF = yes
Force AVP = yes
Enable ICE Support = yes
Enable RTCP Mux = yes
Enable Encryption = yes (SRTP only)
Transport = All - WSS Primary
NAT Mode = force_rport,comedia
DTMF Signaling = RFC2833
Allowed Codes = alaw, ulaw
DTLS Verify = fingerprint
DTLS Setup = act/pass.
```

En Settings > Asterisk SIP Setings > SIP Legacy Settings asegura bajar hasta el final de la pagina y tener configurado:

```ini
transport = udp,wss,tcp
```

Si FreePBX no genera DTLS, comprobar orden de includes de sip.conf y respaldar sip_custom_post.conf fuera de la raíz web. 
Añadir a la sección del interno (ejemplo 9901, sustituir por el real):

```ini
[9901](+)
dtlsenable=yes
dtlsautogeneratecert=yes
dtlsverify=fingerprint
dtlssetup=actpass
dtlsfingerprint=sha-256
dtlsrekey=0
```

No duplicar una sección existente. Confirmar cero llamadas activas con `asterisk -rx 'core show channels count'` antes de `asterisk -rx 'sip reload'`. Verificar logs y `sip show peer 9901`.

## PJSIP (pendiente de validación)

En versiones soportadas, preferir PJSIP. Crear extensión dedicada con WebRTC habilitado, transporte WSS, DTLS-SRTP, ICE, AVPF, RTCP Mux, direct media deshabilitado y codecs compatibles. Comprobar transporte y endpoint efectivos. No cambiar globalmente el modo WebSocket sin evaluar servicios existentes. Referencia: https://docs.asterisk.org/Configuration/WebRTC/Configuring-Asterisk-for-WebRTC-Clients/.
