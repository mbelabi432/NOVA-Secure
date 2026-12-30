# NOVA OS Secure

**Edición Debian de NOVA OS para privacidad, administración segura y ciberseguridad defensiva y educativa.**

> Estado: se han añadido las primeras aplicaciones de escritorio y el catálogo inicial. La ISO todavía no está compilada ni validada.

## Escritorio
- XFCE ligero con identidad visual carbón/violeta.
- **NOVA Security Center:** estado local de firewall, AppArmor, actualizaciones y antivirus; consulta de conexiones y registros; accesos a Lynis y Tor Browser.
- **NOVA Store:** catálogo inicial que consulta paquetes Debian y permite instalarlos o desinstalarlos con confirmación y permisos de administrador.

## Privacidad y herramientas
- **Tor Browser:** integrado mediante el paquete Debian `torbrowser-launcher`; la primera ejecución descarga el navegador oficial y necesita Internet. También se incluye el servicio Tor y torsocks.
- Redes: Wireshark, tcpdump y Nmap para diagnóstico de redes propias o autorizadas.
- Defensa: ClamAV, YARA, Lynis, rkhunter, chkrootkit, AppArmor, auditd y firewalld/UFW.
- Forense: Sleuth Kit.
- Laboratorios: QEMU/KVM, virt-manager y Podman.
- Desarrollo: Python 3, Git y herramientas de compilación.

## Privacidad y uso responsable
Tor y VPN son opciones de privacidad; no garantizan anonimato absoluto. Las herramientas de auditoría se deben usar únicamente en equipos y redes propios o con autorización explícita. NOVA Secure no incluye funciones para evadir controles o eludir bloqueos.

## Construcción
Base prevista: Debian 13 (Trixie) amd64, XFCE y Debian Live Build. Consulta `config/package-lists/nova-secure.list.chroot` y `scripts/build-iso.sh`. El script debe ejecutarse desde la raíz del repositorio en Debian amd64 con conexión, sudo, live-build y espacio libre suficiente.

## Estado real y limitaciones
NOVA Security Center y NOVA Store son primeras versiones funcionales, no productos terminados. La Store usa el gestor APT de Debian y un catálogo curado; todavía no ofrece repositorio propio, valoraciones, capturas ni compatibilidad avanzada. Tor Browser se descarga en su primera ejecución, no se empaqueta dentro de la ISO. No se ha compilado ni probado la ISO. BIOS Legacy y UEFI siguen siendo objetivos pendientes de pruebas.

## Licencias
Cada componente conserva su licencia original. Revisa las condiciones de cada paquete antes de redistribuir una imagen.

*NOVA OS — seguridad para aprender y proteger.*
