# Construcción y validación

1. Usar una máquina Debian 13 amd64 actualizada.
2. Instalar live-build, git, sudo y dependencias de compilación.
3. Clonar este repositorio y ejecutar `scripts/build-iso.sh`.
4. Comprobar que se genera una ISO y calcular su SHA256.
5. Arrancar la ISO en una VM UEFI y otra BIOS Legacy.
6. Verificar red, audio, sesión XFCE, firewall, actualizaciones y cada herramienta declarada.
7. Probar instalación en disco virtual antes de cualquier equipo real.
8. Registrar errores, versiones y hashes en una publicación de GitHub Releases.

## Limitaciones
El script es una base inicial. El hook y la lista de paquetes requieren validación en el entorno de compilación. No se ha compilado ni probado una ISO desde este commit.
