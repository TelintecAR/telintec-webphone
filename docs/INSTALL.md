# Instalación Linux (v0.5.3)

1. Extraer o clonar fuera de la raíz pública. Revisar FREEPBX.md y SECURITY.md. Se requiere Bash, curl, certificados CA válidos y un servidor HTTPS configurado.
2. Ejecutar `sudo bash scripts/install.sh` (o como root sin sudo).
3. Introducir directorio de instalación (por defecto `/var/www/html/phone`, debe no existir), dominio SIP o IPv4, host WSS, puerto, ruta y STUN opcional. Confirmar con `s`. El valor `auto` usa el hostname del navegador. Solo se admiten dominios ASCII e IPv4; no IPv6 ni URL completas. El puerto 443 y una ruta como `/phone-ws` son válidos si el proxy ya está configurado.
4. El instalador descarga JsSIP 3.10.0 de https://jssip.net/download/releases/jssip-3.10.0.min.js con TLS verificado. Si falla, corregir conectividad o CA del sistema; no usar `curl -k`. No instala Node.js, no crea extensiones ni modifica Apache, Asterisk o firewall.
5. Acceder a la URL HTTPS correspondiente al directorio instalado, desde una red autorizada. El certificado debe ser válido para el nombre o IP usados, tanto en la web como en WSS. Una IP privada normalmente requiere una CA interna confiable. Introducir usuario y contraseña SIP, permitir micrófono y comprobar llamadas entrantes, salientes y audio.

## Ejemplos

- PBX y web en el mismo host: SIP `auto`, WSS `auto`, puerto `8089`, ruta `/asterisk/ws` (solo si coincide con la configuración real).
- PBX remota: SIP `pbx.example.com`, WSS `pbx.example.com`, puerto y ruta reales.
- Proxy WSS: SIP `pbx.example.com`, WSS `auto`, puerto `443`, ruta `/phone-ws`. Requiere proxy configurado previamente.

## Cambiar dominio después de instalar

No editar app.js ni index.html. Si SIP y WSS usan `auto`, un cambio de hostname no requiere cambiar config.js siempre que el puerto y la ruta se mantengan. En otros casos, editar exclusivamente config.js o regenerarlo fuera de la raíz pública:

```bash
umask 077
TMP=$(mktemp)
bash scripts/configure.sh "$TMP" && install -m 0644 "$TMP" /var/www/html/phone/config.js
rm -f "$TMP"
```

Realizar antes un backup fuera de la raíz web. `sipDomain` define el dominio SIP; `websocket` define host, puerto y ruta WSS; `iceServers` define STUN. No incluir credenciales TURN permanentes ni contraseñas SIP en código público. Refrescar el navegador sin llamadas activas.

## Actualización

Guardar copia fuera de la raíz web: `cp -a /var/www/html/phone /root/phone-backup-$(date +%Y%m%d-%H%M%S)`. Copiar index.html, style.css, app.js, preflight.js y assets/ desde el nuevo paquete. Conservar config.js y jssip.min.js si son compatibles. Aplicar permisos 0644 a archivos y 0755 a directorios, y restorecon si procede. Refrescar con Ctrl+F5 sin llamada activa. Para revertir, restaurar la copia fuera de horas de uso. No reiniciar servicios.

## Licencia

El software es open source bajo MIT. Conservar `LICENSE` y `NOTICE.md` de la carpeta `phone/` al distribuirlo.
