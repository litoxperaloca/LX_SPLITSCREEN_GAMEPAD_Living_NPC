<p align="center"><a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_Living_NPC"><img src=".github/img/portada.es.jpg" alt="Living NPC Split. Dos familias. Una pantalla." width="100%"></a></p>

<p align="center">
  <a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_Living_NPC/archive/refs/heads/main.zip"><img src=".github/img/b-zip.es.svg" alt="Descargar ZIP"></a>
  <a href="https://steamcommunity.com/sharedfiles/filedetails/?id=3820700754"><img src=".github/img/b-orig.es.svg" alt="Mod original"></a>
  <a href="#mods"><img src=".github/img/b-todos.es.svg" alt="Todos los mods LX"></a>
</p>

<div align="center">

[English](README.md) · **Español** · [Русский](README.ru.md)

`Project Zomboid B42.21+` · `CC0` · [Novedades](CHANGELOG.md)

</div>

# LX Living NPC Split-Screen + Gamepad

Parche de pantalla dividida (splitscreen, coop local) y mando para [Living NPC](https://steamcommunity.com/sharedfiles/filedetails/?id=3820700754): de 2 a 4 jugadores en la misma PC, cada uno con sus compañeros, su familia, su base y sus ventanas.

<table>
  <tr>
    <td width="33%" valign="top">Cada uno con sus compañeros, su familia y su base.</td>
    <td width="33%" valign="top">Cada ventana se abre en la mitad de quien la pidió.</td>
    <td width="33%" valign="top">Todo con el mando: hablar, dar órdenes, inventario y curaciones.</td>
  </tr>
</table>

> [!NOTE]
> **Versión temprana.** Todavía sin probar en partida: se verificó fuera del juego, con su motor de Lua, para 1, 2, 3 y 4 jugadores.

<h3><img src=".github/img/t-hace.es.svg" alt="Qué hace" width="100%"></h3>

- **Tus compañeros son tuyos.** Grupo, familia, base, trabajos, viajes y curaciones son de quien los pide. En el original todo contestaba por el jugador 1.
- **Las ventanas, en tu parte de la pantalla.** Una por jugador a la vez: abrir la tuya no cierra la del otro. Si es más grande que tu parte, se recorta y la corrés con el mando.
- **Nombres, medidores, diálogos y pedidos de ayuda** se dibujan para cada jugador, con los suyos. El original apagaba los diálogos y los pedidos al dividir la pantalla.
- **Todo se maneja con el mando.** Hablar, dar órdenes, inventario, trabajo, viajes, curaciones, listas, solapas, escribir y arrastrar.
- **Hablar no para el juego** cuando hay dos o más jugadores.
- **Curaciones que funcionan en tus partidas.** El archivo para jugar en línea se cargaba siempre y tapaba el sistema de salud. La curación rápida, la clínica, lavar vendas y los médicos que curan al jugador no hacían nada, tampoco en partidas de una sola persona.
- **Más liviano.** Con 100 zombis cerca y 4 compañeros, lo que Living NPC gasta en cada cuadro bajó de 30 a unos 10 ms en la PC donde se midió, fuera del juego.
- **No se redistribuye ningún archivo de Living NPC.** Se leen de tu copia instalada y se parchean en memoria. Si una actualización cambia un fragmento, ese parche se omite y se avisa en pantalla al empezar la partida.

<h3><img src=".github/img/t-mando.es.svg" alt="Con el mando" width="100%"></h3>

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

Si morís y tenés un heredero, <kbd>Y</kbd> sigue la partida con esa persona. El jugador 1 puede usar teclado y mouse o un mando; los demás necesitan mando.

<h3><img src=".github/img/t-instalar.es.svg" alt="Instalación" width="100%"></h3>

**Necesita:** [Living NPC](https://steamcommunity.com/sharedfiles/filedetails/?id=3820700754), [Bandits](https://steamcommunity.com/sharedfiles/filedetails/?id=3268487204), [ZombieBuddy](https://steamcommunity.com/sharedfiles/filedetails/?id=3619862853).<br>
**Opcional:** [LX Bandits Split-Screen Fix](https://github.com/litoxperaloca/LX_BanditsSplit).

1. **Bajá el ZIP.** Todavía no está en Steam: [descargalo de acá](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_Living_NPC/archive/refs/heads/main.zip), descomprimilo y copiá la carpeta a tus mods, como se explica más abajo. En Steam, suscribite a [Living NPC](https://steamcommunity.com/sharedfiles/filedetails/?id=3820700754), [Bandits](https://steamcommunity.com/sharedfiles/filedetails/?id=3268487204) y [ZombieBuddy](https://steamcommunity.com/sharedfiles/filedetails/?id=3619862853).
2. **Poné el LX abajo.** En **Mods**, en el menú principal, activá todos y dejá este después de Living NPC, Bandits y ZombieBuddy. El `mod.info` ya lo declara. Con activarlo una vez alcanza para todos los jugadores. Las partidas guardadas tienen su propia lista: cambiala también ahí.
3. **Decile que sí a ZombieBuddy.** La primera vez puede preguntar si carga la parte en Java de Living NPC. Es normal. Este mod no tiene parte Java.

<details>
<summary><b>Instalar a mano</b></summary>

1. Descargá [el ZIP](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_Living_NPC/archive/refs/heads/main.zip) y descomprimilo.
2. Cambiale el nombre a la carpeta `LX_SPLITSCREEN_GAMEPAD_Living_NPC-main` por `LX_SPLITSCREEN_GAMEPAD_Living_NPC` y copiala a tu carpeta de mods:
   - Windows: `C:\Users\<vos>\Zomboid\mods\`
   - Linux: `~/Zomboid/mods/`
   - macOS: `~/Library/Application Support/Zomboid/mods/`
3. Tiene que quedar `...\Zomboid\mods\LX_SPLITSCREEN_GAMEPAD_Living_NPC\42\mod.info`. Abrí el juego, entrá a **Mods** y activalo.

</details>

<h3><img src=".github/img/t-opciones.es.svg" alt="Opciones" width="100%"></h3>

En **Opciones → MODS → LX Living NPC**:

- Si las conversaciones paran el juego en pantalla dividida. Viene apagado.
- Si se muestra qué hace cada botón debajo de las primeras ventanas. Viene prendido.

### Notas

- Hecho para Living NPC 2.3.1 y Bandits 42.22.
- Para que los bandidos también tengan en cuenta a todos los jugadores, sumá [LX Bandits Split-Screen Fix](https://github.com/litoxperaloca/LX_BanditsSplit).

### Límites conocidos

- Con 3 o 4 jugadores en 1280x720, cada parte mide 640x360. Las ventanas grandes no entran enteras: se recortan y las vas corriendo. En 1920x1080 entran mejor.
- La rueda rápida para hablar con alguien necesita 400 píxeles de alto. Con menos, las mismas opciones salen en un menú común.
- Una sola comida en grupo a la vez, la llame quien la llame.
- Living NPC solo viene en inglés y coreano.
- No está probado en línea ni junto a los agregados de Living NPC (Appearance Lab, Rehabilitation, Tactical Command).

<a name="mods"></a>

<h3><img src=".github/img/t-suite.es.svg" alt="Más mods para dos" width="100%"></h3>

**Los mods preguntan por «el jugador». Siempre contesta el 1.** La pantalla dividida es la modalidad con más bugs de la B42 estable, y los mods que valen la pena están pensados para un jugador o para online. Con mando es peor: el apuntado nuevo ni siquiera deja dispararle a un zombi en el suelo. Los mods LX cierran esa brecha. Cada uno funciona por separado: instalá solo los que precises.

<p align="center">
<a href="https://github.com/litoxperaloca/LX_SplitAim"><img src=".github/img/m-split-aim.jpg" alt="Split Aim. Volvé a pegarle al que está en el piso." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_BanditsSplit"><img src=".github/img/m-bandits-split.jpg" alt="Bandits Split. Los bandidos ya saben que son dos." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_Extraction_mode_Splitscreen_gamepad"><img src=".github/img/m-extraction.jpg" alt="Extraction Mode. Entren los dos. Salgan los dos." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_TaxiDriver"><img src=".github/img/m-taxi-driver.jpg" alt="Taxi Driver. Pedí un taxi en pleno apocalipsis." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_JUAN_DE_LOS_MUERTOS"><img src=".github/img/m-juan-de-los-muertos.jpg" alt="Juan de los Muertos. Matamos a sus seres queridos. ¿En qué le puedo servir?" width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_ALifeSplit"><img src=".github/img/m-a-life-split.jpg" alt="A-Life Split. Los NPC ven a los dos. Y actúan en consecuencia." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_CoopFixes"><img src=".github/img/m-coop-fixes.jpg" alt="Co-op Fixes. El parche que hay que poner primero." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_HeliPackSplit"><img src=".github/img/m-heli-pack.jpg" alt="Heli Pack Split. El jugador 2 también vuela." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_JOYRIDE"><img src=".github/img/m-joyride.jpg" alt="Joyride Split. Uno maneja. El otro dispara desde el techo." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_CompanionCommand"><img src=".github/img/m-companion-command.jpg" alt="Companion Command. Una cuadrilla para cada uno." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_CONTEXTMENU_BUILDING"><img src=".github/img/m-quick-build.jpg" alt="Quick Build. Construí sin abrir la ventana gigante." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_WELCOME_PACKAGE"><img src=".github/img/m-starter-kit.jpg" alt="Starter Kit. Escopeta, machete y mochila desde el minuto uno." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_SKILLS_IMPROVE"><img src=".github/img/m-skills-boost.jpg" alt="Skills Boost. Arrancá peleando, no subiendo niveles." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_NextGenNPCSplit"><img src=".github/img/m-nextgen-npc.jpg" alt="NextGen NPC Split. Amy cocina para los dos." width="15%"></a>
<img src=".github/img/m-living-npc-aca.jpg" alt="Living NPC Split. Dos familias. Una pantalla." width="15%">
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_ReviveFriend"><img src=".github/img/m-revive-friend.jpg" alt="Revive Friend Split. Un botón para levantar a tu amigo." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_YoTeLlevo"><img src=".github/img/m-yo-te-llevo.jpg" alt="Yo Te Llevo Split. Herido en la pierna, al hombro del otro." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL"><img src=".github/img/m-last-hospital.jpg" alt="Last Hospital Split. La misma historia, contada a los dos." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_Stay-With-Me"><img src=".github/img/m-stay-with-me.jpg" alt="Stay With Me Split. Ella se queda con los dos." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_GirlfriendMod"><img src=".github/img/m-girlfriend.jpg" alt="Girlfriend Mod Split. Una pareja para cada uno." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_TheodoreSplit"><img src=".github/img/m-theodore.jpg" alt="Theodore Split. Tu hijo por fin los ve a los dos." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_NPCBasesSplit"><img src=".github/img/m-npc-bases.jpg" alt="NPC Bases Split. El mapa se sigue poblando mientras viajan." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_HydeCoSplit"><img src=".github/img/m-underground.jpg" alt="Knox Underground Split. Bajen los dos. Cada uno con su máscara." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_TEXTURE_OPTIMIZER"><img src=".github/img/m-texture-optimizer.jpg" alt="Texture Optimizer. Aparece un auto y la pantalla no se congela." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_GunworksSplit"><img src=".github/img/m-gunworks.jpg" alt="Gunworks Split. La granada cae donde apuntás." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_LifestyleSplit"><img src=".github/img/m-lifestyle.jpg" alt="Lifestyle Split. Bailen juntos. El mundo ya se terminó." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_RasBodySplit"><img src=".github/img/m-ras-body.jpg" alt="ra’s Body Split. El jugador 2 vuelve tal como lo dejaste." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_BanditsVehiclesExp"><img src=".github/img/m-bandits-vehicles.jpg" alt="Bandits Vehicles Split. Vienen en auto. Y ahora van por los dos." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_BetterPerformanceOnLowPCs"><img src=".github/img/m-low-pc.jpg" alt="Better Performance. Que la pila de muertos no te frene el juego." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_PERFORMANCE"><img src=".github/img/m-split-performance.jpg" alt="Split-Screen Performance. El juego pinta todo dos veces. Este mod lo reparte." width="15%"></a>
</p>

<details>
<summary><b>Qué hace cada uno</b></summary>

- [LX Split Aim](https://github.com/litoxperaloca/LX_SplitAim). Volvé a pegarle al que está en el piso.
- [LX Bandits Split-Screen Fix](https://github.com/litoxperaloca/LX_BanditsSplit). Los bandidos ya saben que son dos.
- [LX Extraction Mode Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_Extraction_mode_Splitscreen_gamepad). Entren los dos. Salgan los dos.
- [LX Taxi Driver](https://github.com/litoxperaloca/LX_TaxiDriver). Pedí un taxi en pleno apocalipsis.
- [LX Juan de los Muertos](https://github.com/litoxperaloca/LX_JUAN_DE_LOS_MUERTOS). Matamos a sus seres queridos. ¿En qué le puedo servir?
- [LX A-Life Split-Screen Fix](https://github.com/litoxperaloca/LX_ALifeSplit). Los NPC ven a los dos. Y actúan en consecuencia.
- [LX Coop Fixes](https://github.com/litoxperaloca/LX_CoopFixes). El parche que hay que poner primero.
- [LX Heli Pack Split-Screen Fix](https://github.com/litoxperaloca/LX_HeliPackSplit). El jugador 2 también vuela.
- [LX Joyride Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_JOYRIDE). Uno maneja. El otro dispara desde el techo.
- [LX Companion Command Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_CompanionCommand). Una cuadrilla para cada uno.
- [LX Split-Screen Quick Build](https://github.com/litoxperaloca/LX_SPLITSCREEN_CONTEXTMENU_BUILDING). Construí sin abrir la ventana gigante.
- [LX Split-Screen Welcome Package](https://github.com/litoxperaloca/LX_SPLITSCREEN_WELCOME_PACKAGE). Escopeta, machete y mochila desde el minuto uno.
- [LX Split-Screen Skills Boost](https://github.com/litoxperaloca/LX_SPLITSCREEN_SKILLS_IMPROVE). Arrancá peleando, no subiendo niveles.
- [LX NextGen NPC Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_NextGenNPCSplit). Amy cocina para los dos.
- [LX Revive Friend Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_ReviveFriend). Un botón para levantar a tu amigo.
- [LX Yo Te Llevo Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_YoTeLlevo). Herido en la pierna, al hombro del otro.
- [LX Last Hospital Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL). La misma historia, contada a los dos.
- [LX Stay With Me Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_Stay-With-Me). Ella se queda con los dos.
- [LX Girlfriend Mod Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_GirlfriendMod). Una pareja para cada uno.
- [LX Theodore Split-Screen Fix](https://github.com/litoxperaloca/LX_TheodoreSplit). Tu hijo por fin los ve a los dos.
- [LX NPC Bases Split-Screen Fix](https://github.com/litoxperaloca/LX_NPCBasesSplit). El mapa se sigue poblando mientras viajan.
- [LX HydeCo Underground Split-Screen Fix](https://github.com/litoxperaloca/LX_HydeCoSplit). Bajen los dos. Cada uno con su máscara.
- [LX Split-Screen Texture Optimizer](https://github.com/litoxperaloca/LX_SPLITSCREEN_TEXTURE_OPTIMIZER). Aparece un auto y la pantalla no se congela.
- [LX Gunworks Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_GunworksSplit). La granada cae donde apuntás.
- [LX Lifestyle Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_LifestyleSplit). Bailen juntos. El mundo ya se terminó.
- [LX ra's Body Mod Split-Screen Fix](https://github.com/litoxperaloca/LX_RasBodySplit). El jugador 2 vuelve tal como lo dejaste.
- [LX Bandits Vehicles Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_BanditsVehiclesExp). Vienen en auto. Y ahora van por los dos.
- [LX Better Performance on Low PCs](https://github.com/litoxperaloca/LX_BetterPerformanceOnLowPCs). Que la pila de muertos no te frene el juego.
- [LX Split-Screen Performance](https://github.com/litoxperaloca/LX_SPLITSCREEN_PERFORMANCE). El juego pinta todo dos veces. Este mod lo reparte.

</details>

¿Encontraste un error? [Contalo acá](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_Living_NPC/issues) y sumá el final de tu archivo `console.txt`.

Si estos mods te arreglaron el coop, podés invitarme un café.

<a href="https://ko-fi.com/T2O829VMQJ"><img src=".github/img/b-cafe.es.svg" alt="Invitame un café"></a>

### Créditos

[Living NPC](https://steamcommunity.com/sharedfiles/filedetails/?id=3820700754) es de sus autores. Este parche no incluye sus archivos y no sirve sin ellos: suscribite al original y dejale tu voto ahí.

### Licencia

**CC0 1.0 Universal**, dominio público. Hacé lo que quieras: copialo, modificalo, metelo en un modpack, publicalo, vendelo. No hace falta permiso ni crédito (aunque siempre se agradece). Ver [`LICENSE`](LICENSE).

<details>
<summary><b>Cómo está hecho</b></summary>

- `42/media/lua/shared/LXLN_Core.lua`: de qué jugador se trata, memoria por jugador y su parte de la pantalla. `LXLN_Rhythm.lua`: un solo enganche para las tareas por zombi y por cuadro.
- `42/media/lua/client/LXLN_*.lua`: ventanas, puntero del mando, porción de la rueda de gestos, opciones y pantalla de muerte.
- Los demás archivos tienen el mismo nombre que uno de Living NPC y lo reemplazan: leen el original instalado, le aplican los parches en memoria y lo ejecutan. De él solo llevan los fragmentos cortos que hacen falta para encontrar dónde va cada cambio.
- Los textos salen de `textos.json`.

</details>

<p align="center"><sub>Mods hechos por <a href="https://github.com/litoxperaloca">litoxperaloca</a>, sin relación con The Indie Stone. Project Zomboid es de ellos y cada mod original es de su autor.</sub></p>
