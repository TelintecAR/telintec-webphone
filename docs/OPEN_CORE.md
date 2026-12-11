# Estrategia Open Core de TELINTEC WebPhone

TELINTEC mantiene dos líneas independientes de producto:

| Edición | Repositorio previsto | Visibilidad | Licencia |
|---|---|---|---|
| Community | telintec-webphone | Público | MIT |
| Professional | telintec-webphone-pro | Privado | Núcleo MIT; módulos nuevos comerciales |

Community mantiene llamadas entrantes y salientes, DTMF, mute, hold, DND, historial local, branding e instalador universal. Es utilizable sin pago ni límite temporal.

Professional prevé transferencias ciegas y asistidas, gestión de múltiples llamadas, conferencia a tres, agenda, presencia e integraciones. Estas funcionalidades son una hoja de ruta, no capacidades implementadas. Las transferencias requieren validar SIP REFER/Replaces y el soporte de la PBX; la conferencia requiere evaluar ConfBridge y su integración segura.

Las mejoras compartidas se desarrollan en Community y se integran selectivamente en Professional. Nunca publicar código comercial, secretos o datos de clientes en el repositorio público. Las versiones ya distribuidas bajo MIT conservan sus derechos, incluso para uso comercial por terceros. Conservar avisos de copyright y licencias de terceros. Las contribuciones externas conservan sus licencias; verificar derechos antes de aplicar otra licencia a código nuevo. No se exige una licencia comercial para usar Community.

La marca TELINTEC no se concede por la licencia de copyright. La edición comercial tendrá condiciones contractuales propias, pendientes de aprobación. El JavaScript entregado al navegador es inspeccionable; evaluar backend y autorización de funcionalidades avanzadas, sin confiar en controles exclusivamente del cliente.
