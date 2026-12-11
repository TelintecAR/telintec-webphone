# Seguridad

- No publicar 8088/8089 directamente: pueden exponer AMI HTTP y ARI. Piloto en VPN/red autorizada; para producción, proxy inverso WSS dedicado por 443 y restricción de interfaces administrativas.
- Certificados válidos, firewall RTP/NAT e ICE revisados, credenciales robustas, límites de llamadas y medidas antifraude.
- Asterisk 16 fuera de soporte: migrar antes de exposición comercial.
- Nunca guardar contraseñas SIP, certificados privados, CDR ni configuraciones de clientes en Git. config.js es público en el navegador.
- Historial local: no es CDR oficial; eliminarlo al usar dispositivos compartidos. DND solo afecta al WebPhone y se reinicia al recargar o cerrar sesión.
- El repositorio privado no impide que usuarios del navegador inspeccionen JavaScript desplegado.
- Conservar los avisos MIT de TELINTEC y las licencias de terceros; respetar los derechos de marca. Ver `phone/NOTICE.md`.
