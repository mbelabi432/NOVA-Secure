# NOVA OS Secure

**Edición Debian de NOVA OS para privacidad, administración segura y ciberseguridad defensiva y educativa.**

> Estado: base de proyecto y configuración inicial. Aún no es una ISO compilada ni una distribución validada.

## Identidad visual
- Marca: NOVA Secure.
- Icono: `assets/nova-secure.svg`.
- Tema: carbón, violeta eléctrico y blanco.
- Escritorio objetivo: XFCE para mantener un consumo moderado de recursos.

## Funciones previstas
- Centro de seguridad: estado del firewall, actualizaciones, integridad y registros.
- Privacidad: Tor Browser (instalación opcional desde fuente oficial), integración VPN mediante NetworkManager, DNS cifrado cuando esté configurado y comprobaciones de fugas DNS/IPv6.
- Redes: Wireshark, tcpdump, Nmap y Zenmap para diagnóstico de redes propias o autorizadas.
- Seguridad web: OWASP ZAP para pruebas autorizadas.
- Vulnerabilidades: Greenbone/OpenVAS, sujeto a instalación y configuración adicional.
- Forense: Autopsy y Sleuth Kit.
- Ingeniería inversa: Ghidra y Cutter.
- Defensa de endpoints: ClamAV, YARA y Lynis.
- Laboratorio: QEMU/KVM, virt-manager, Podman y Docker (opcionales).
- Desarrollo: Python 3, Git y herramientas de compilación.

## Privacidad y límites
NOVA Secure no incluye rotación de IP para eludir bloqueos, ocultar ataques ni evadir controles. Tor y VPN son opciones de privacidad; no garantizan anonimato absoluto. Las herramientas de auditoría se deben usar únicamente en equipos y redes propios o con autorización explícita.

## Construcción
La base prevista es Debian 13 (Trixie) amd64 con Debian Live Build y XFCE. Consulta:
- `config/package-lists/nova-secure.list.chroot`
- `config/hooks/live/0100-nova-secure-config.hook.chroot`
- `scripts/build-iso.sh`

Requisitos de compilación: Debian/Ubuntu amd64, conexión a Internet, permisos sudo, live-build y espacio libre suficiente. BIOS Legacy y UEFI son objetivos de arranque; deben probarse en máquinas virtuales y hardware real antes de publicar.

## Estado real
Este repositorio contiene una estructura inicial de construcción y documentación. La presencia de un paquete en la lista no significa que ya esté instalado en una ISO. Greenbone, Ghidra, Autopsy, Tor Browser y otros componentes pueden requerir repositorios, instalación o configuración adicional. No se publica una ISO hasta completar compilación, pruebas de arranque, revisión de paquetes y generación de SHA256.

## Uso responsable
Solo auditorías autorizadas, formación y protección de sistemas. No se ofrece soporte para intrusión, robo de credenciales, malware ni acceso no autorizado.

## Licencias
Cada componente conserva su licencia original. Revisa las condiciones de cada paquete antes de redistribuir una imagen.

*NOVA OS — seguridad para aprender y proteger.*
