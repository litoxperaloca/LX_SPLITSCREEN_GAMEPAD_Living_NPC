<div align="center">

[English](README.md) · **Español** · [Русский](README.ru.md)

`Project Zomboid B42.21+` · [Cambios](CHANGELOG.md) · `CC0`

</div>

# LX Living NPC: pantalla dividida y mandos

Parche de pantalla dividida (splitscreen, coop local) y mandos para [Living NPC](https://steamcommunity.com/sharedfiles/filedetails/?id=3820700754), en Project Zomboid Build 42: de 2 a 4 jugadores, una PC, un mando cada uno.

Living NPC está hecho para un jugador con mouse. En pantalla dividida todo contestaba por el jugador 1: ventanas, menús, nombres y compañeros. Acá cada jugador tiene lo suyo.

> [!NOTE]
> **Versión temprana.** Por ahora probada fuera del juego, con 1, 2, 3 y 4 jugadores. Si algo falla, contame en qué ventana.

## Qué hace

- **Tus compañeros son tuyos.** Grupo, familia, base, trabajos, viajes y curaciones son de quien los pide.
- **Las ventanas, en tu parte de la pantalla.** Una por jugador a la vez: abrir la tuya no cierra la del otro. Si es más grande que tu parte, se recorta y la corrés con el mando.
- **Nombres, medidores, diálogos y pedidos de ayuda** se dibujan para cada jugador, con sus compañeros.
- **Todo se maneja con el mando.** Hablar, dar órdenes, inventario, trabajo, viajes, curaciones, listas, solapas, escribir y arrastrar.
- **Hablar no para el juego** cuando hay dos o más jugadores. Se cambia en **Opciones → MODS**.
- **Más liviano.** Con 100 zombis cerca, el trabajo por cuadro baja de 10 ms a unos 0,5 ms en nuestras mediciones, y el peor cuadro de más de 10 ms a unos 5 ms.
- **Las curaciones funcionan en partidas propias.** El archivo para jugar por red se cargaba siempre y reemplazaba el sistema de salud, así que la curación rápida, la clínica, lavar vendas y los médicos que curan al jugador no hacían nada.
- **No se redistribuye nada de Living NPC.** Sus archivos se leen de tu copia instalada y se parchean en memoria. Si una actualización cambia un fragmento, ese parche se omite y se avisa en pantalla al empezar.

## Mando

Abrí la rueda de gestos del juego (<kbd>cruceta abajo</kbd>) y elegí **Living NPC**: la gente cercana, las mismas ventanas que los íconos de la izquierda y lo que tenés enfrente.

| Botón | En una ventana |
|---|---|
| <kbd>Cruceta</kbd> | Saltar a lo que sigue |
| <kbd>Stick derecho</kbd> | Mover el puntero libremente |
| <kbd>A</kbd> | Elegir; mantenida, arrastrar |
| <kbd>B</kbd> | Volver o cerrar |
| <kbd>X</kbd> | Opciones (clic derecho) |
| <kbd>Y</kbd> | Elegir varios (Ctrl + clic) |
| <kbd>LB</kbd> <kbd>RB</kbd> | Solapa anterior y siguiente |
| <kbd>LT</kbd> <kbd>RT</kbd> | Subir y bajar |

Si morís y tenés un heredero, <kbd>Y</kbd> sigue la partida con esa persona.

El jugador 1 puede usar teclado y mouse o un mando; los demás necesitan mando.

## Instalación

**Necesita:** [Living NPC](https://steamcommunity.com/sharedfiles/filedetails/?id=3820700754), [Bandits2](https://steamcommunity.com/sharedfiles/filedetails/?id=3268487204), [ZombieBuddy](https://steamcommunity.com/sharedfiles/filedetails/?id=3619862853). Con dos o más jugadores usá también [LX_BanditsSplit](https://github.com/litoxperaloca/LX_BanditsSplit), que hace lo mismo para Bandits2.

1. Copiá la carpeta a `C:\Users\<vos>\Zomboid\mods\` (Linux: `~/Zomboid/mods/`, macOS: `~/Library/Application Support/Zomboid/mods/`).
2. En **Mods**, en el menú principal, activá todos y dejá este después de Living NPC. Cada partida guardada tiene su propia lista: cambiala también ahí.

Hecho para Living NPC 2.3.1. No trae parte Java propia.

## Límites conocidos

- Con 3 o 4 jugadores en 1280x720 cada parte mide 640x360. Las ventanas grandes no entran enteras: se recortan y las vas corriendo. En 1920x1080 entran mejor.
- La rueda rápida para hablar con alguien necesita 400 píxeles de alto. Con menos, las mismas opciones salen en un menú común.
- Una sola comida en grupo a la vez, la llame quien la llame.
- El original solo viene en inglés y coreano.
- El juego por red no está probado.

## Licencia

CC0 1.0, dominio público. Living NPC es de sus autores: pediles permiso antes de usar sus archivos.
