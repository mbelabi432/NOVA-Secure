# NOVA Secure — catálogo de herramientas

| Área | Herramientas | Uso previsto |
|---|---|---|
| Redes | Wireshark, tcpdump, Nmap, Zenmap | Diagnóstico y auditorías autorizadas |
| Web | OWASP ZAP | Pruebas de aplicaciones propias o autorizadas |
| Endpoints | ClamAV, YARA | Detección y clasificación defensiva |
| Sistema | Lynis, AppArmor, auditd, firewalld | Revisión y protección del sistema |
| Forense | Sleuth Kit | Análisis de evidencias con autorización |
| Laboratorio | QEMU/KVM, virt-manager, Podman | Entornos aislados de aprendizaje |
| Privacidad | Tor Browser, VPN de NetworkManager | Privacidad bajo decisión del usuario |
| Desarrollo | Python, Git, build-essential | Automatización y desarrollo defensivo |

## Componentes que requieren pasos adicionales
Greenbone/OpenVAS, Ghidra, Cutter y Autopsy pueden necesitar repositorios, paquetes externos o configuración adicional según la versión de Debian. No se deben anunciar como preinstalados hasta verificarlos en la ISO final.

## Privacidad de red
La integración VPN se realiza mediante perfiles de NetworkManager. Tor Browser se instalará desde la distribución oficial del proyecto cuando se empaquete. El sistema puede mostrar la IP pública y realizar comprobaciones DNS/IPv6, pero no cambia direcciones IP por sí solo ni promete anonimato absoluto.

## Reglas de uso
No escanear redes ajenas sin permiso. No recolectar credenciales de terceros. No ejecutar muestras sospechosas fuera de un laboratorio aislado.
