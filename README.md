# kebianos-desktop-common

`kebianos-desktop-common` es un metapaquete Debian para instalar el entorno de escritorio de KebianOS basado en **KDE Plasma**. No contiene el escritorio: declara dependencias para que APT instale Plasma, sus componentes y una selección de aplicaciones.

## Qué instala

Según `debian/control`, el metapaquete reúne:

- Plasma, KDE Standard, Dolphin y herramientas y ajustes de KDE.
- Discover con integración Flatpak, KDE Connect y portales de escritorio.
- Gestión de red, audio, energía, pantallas, discos, firewall y bóvedas de Plasma.
- Fuentes, temas y componentes de accesibilidad/idiomas seleccionados.
- Aplicaciones de uso diario, entre ellas VLC, Metrolist, Transmission, simple-scan y utilidades de discos.
- Servicios y componentes de inicio como SDDM y `systemd-timesyncd`.

La lista exacta de dependencias del paquete está en [`debian/control`](debian/control); APT resolverá qué versiones son compatibles con la suite configurada. El paquete está pensado para KebianOS sobre Debian 13 y puede no funcionar igual en otras distribuciones.

## Compilar y probar

Con `build-essential`, `devscripts` y `debhelper` instalados:

```sh
make build
make simulated
```

`make build` crea el `.deb`. `make simulated` muestra qué instalaría APT sin aplicar los cambios. Para instalar el paquete localmente, revisa primero la simulación y luego ejecuta `make install` (requiere `sudo` y modifica el sistema).

## Contribuir

Los cambios en la selección de aplicaciones deben reflejarse tanto en `debian/control` como en esta documentación. Comprueba una instalación en una máquina virtual antes de proponer una actualización del metapaquete.
