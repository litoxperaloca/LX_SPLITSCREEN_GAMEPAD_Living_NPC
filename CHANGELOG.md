# Cambios

## 0.1.0 (2027-01-01)

Primera versión, sobre Living NPC 2.3.1 y Bandits2 42.22. Probada fuera del juego; falta la partida de verdad.

### Pantalla dividida
- **Cada jugador con lo suyo.** Compañeros, familia, base, trabajos, viajes, curaciones y menús son de quien los pide. El original contestaba siempre por el jugador 1.
- **Cada ventana en la parte de su dueño**, y una por jugador a la vez: abrir la tuya no cierra la del otro. Si es más grande que tu parte, se recorta y se corre con el mando.
- **Nombres, medidores, diálogos y pedidos de ayuda** se dibujan una vez por jugador, con los suyos. El original apagaba los diálogos y los pedidos al dividir la pantalla.
- **Hablar no para el juego** si hay dos o más jugadores (se cambia en Opciones → MODS).
- Con pantalla angosta, el inventario, el almacén y el trabajo acomodan sus columnas.

### Mando
- **Todo lo del mod se maneja con el mando.** Un puntero salta de un botón al otro con la cruceta o va libre con el stick derecho. Listas, solapas, menús, arrastrar y escribir.
- **Living NPC está en la rueda de gestos** (cruceta abajo): con quién hablar y las mismas ventanas que los íconos de la izquierda.
- **Al morir, Y sigue la partida con tu heredero.** Antes solo se podía con el mouse.

### Rendimiento
- Con 100 zombis cerca y 4 compañeros, lo que Living NPC gasta en cada cuadro baja de 30 a unos 10 ms en la PC donde se midió, fuera del juego. Los 43 enganches que corrían para cada zombi ahora son uno, que solo atiende a los compañeros.
- Las 130 tareas por cuadro se reparten: el peor cuadro medido baja de más de 10 ms a unos 5 ms.

### Errores del original que se corrigen
- **Curaciones en partidas propias.** El archivo para jugar por red se cargaba siempre y pisaba el sistema de salud. La curación rápida, la clínica, lavar vendas y que un médico cure al jugador no funcionaban.
- Cada vez que se abría la ventana de viajes quedaba otra escondida dentro del juego.
