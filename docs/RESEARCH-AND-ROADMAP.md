# NOVA Secure — investigación y plan de mejora

## Referencias estudiadas
- Kali Linux separa Installer, NetInstaller, Live y Everything. Sus metapaquetes permiten seleccionar conjuntos de herramientas en vez de instalarlo todo en cada ISO.
- Debian Live permite listas de paquetes modulares y hooks para construir imágenes reproducibles.
- Bazzite documenta Secure Boot, cifrado, actualizaciones y recuperación como parte de la experiencia de sistema.

## Objetivo de NOVA Secure
Plataforma de aprendizaje, privacidad y defensa para equipos propios o laboratorios con autorización. No debe intentar ser una copia de todas las herramientas de Kali ni incluir todo en la ISO.

## Contenido recomendado
- Perfiles de herramientas: diagnóstico de red, auditoría defensiva, seguridad web en laboratorio, análisis forense y respuesta a incidentes.
- Herramientas defensivas presentes: Wireshark, tcpdump, Nmap, ClamAV, YARA, Lynis, AppArmor, auditd, firewall y Sleuth Kit.
- Añadir herramientas adicionales solo tras comprobar disponibilidad, licencia, mantenimiento, tamaño y dependencias en Debian estable.
- NOVA Security Center: estado de firewall, AppArmor, actualizaciones, servicios, logs, integridad, copias de seguridad y guía de privacidad.
- NOVA Store con categorías por perfil y advertencias claras para herramientas de laboratorio.
- Tor Browser como opción de privacidad, explicando límites y necesidad de descargar/actualizar desde fuente oficial.
- Laboratorios aislados con máquinas virtuales y snapshots; nunca ejecutar muestras desconocidas en el equipo principal.

## Límites de diseño
No incluir automatismos para acceder a sistemas ajenos, robar credenciales, desplegar malware o evadir controles. No anunciar herramientas como instaladas si solo aparecen en documentación.

## Próximos hitos
1. Validar paquete por paquete en Debian 13 amd64.
2. Separar paquetes base y módulos opcionales para reducir el tamaño ISO.
3. Mejorar Security Center con estado real y manejo de errores.
4. Mejorar NOVA Store con fuentes verificadas, permisos y comprobación del resultado de APT.
5. Añadir manual, hashes, SBOM, lista de paquetes y pruebas de arranque.

## Criterios de aceptación
ISO reproducible, instalación offline básica si se anuncia, arranque UEFI/Legacy probado, paquete instalado verificado, tienda probada, firewall/AppArmor comprobados y guía de uso responsable.
