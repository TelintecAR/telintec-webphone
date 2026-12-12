# TELINTEC WebPhone — Community Edition

Softphone empresarial basado en JsSIP y WebRTC para FreePBX/Asterisk. Versión del repositorio: **0.5.3**. Incluye llamadas entrantes/salientes, DTMF, mute, hold, historial local, DND y branding TELINTEC.

<img width="1207" height="872" alt="image" src="https://github.com/user-attachments/assets/a9f6a6a5-5496-4e89-8561-b30eebabc094" />

## Instalación

Consultar [INSTALL](docs/INSTALL.md), [FreePBX](docs/FREEPBX.md), [seguridad](docs/SECURITY.md) y [diagnóstico](docs/TROUBLESHOOTING.md). No requiere Node.js en la PBX. JsSIP 3.10.0 se obtiene de su distribución oficial; no se incluye en el repositorio.

```bash
bash scripts/install.sh
```

El instalador solicita dominio SIP, host WSS, puerto, ruta, STUN opcional y directorio. El modo auto detecta el hostname del navegador. El instalador solo crea una instalación nueva; no modifica Asterisk, Apache ni el firewall. Para actualizar, conservar la configuración local y seguir INSTALL.

## Desarrollo

`bash scripts/check.sh` comprueba sintaxis y archivos. `bash scripts/package.sh` genera el ZIP en `dist/`. Node.js solo es necesario para la comprobación de sintaxis en desarrollo/CI. GitHub Actions ejecuta estas comprobaciones y conserva el ZIP como artefacto; un tag `v*` permite publicar una release.

La telefonía base fue validada en ELX; DND, branding y perfil universal requieren pruebas de aceptación. No hay credenciales en el repositorio. 

## Licencia y autoría


TELINTEC WebPhone — creado por TELINTEC.
Copyright (c) 2026 TELINTEC. Licencia MIT (SPDX: MIT).

El software puede utilizarse, copiarse, modificarse y redistribuirse libremente, incluso con fines comerciales, conservando el aviso de copyright y el texto de la licencia MIT en todas las copias o partes sustanciales. No es obligatorio publicar las modificaciones ni mantener el logo visible en la interfaz.

Atribución recomendada: «Basado en TELINTEC WebPhone, desarrollado por TELINTEC — licencia MIT». https://telintec.net.ar/

La licencia de copyright no concede derechos de marca ni autorización para presentar una versión modificada como producto oficial de TELINTEC.

JsSIP 3.10.0 es una dependencia externa bajo su propia licencia MIT. Conservar sus avisos originales y los de las dependencias incluidas al redistribuirla. Repositorio oficial: https://github.com/versatica/JsSIP. La librería no se incluye en este ZIP; el instalador la descarga desde su distribución oficial.

Texto legal: [MIT License](LICENSE). [Aviso de autoría y terceros](phone/NOTICE.md).

## Modelo Open Core

Community es gratuita y de código abierto bajo MIT. Professional será una edición comercial separada, con funcionalidades avanzadas previstas. Consultar [estrategia Open Core](docs/OPEN_CORE.md). No se requiere licencia comercial para Community.
