# Banco de física (UT3.3)

Banco de física de clase con mis cambios y una pantalla jugable hecha con cajas, rampas y un péndulo.

## Cómo abrirlo

1. Abrir Godot 4.7.
2. Importar `project.godot`.
3. **F5** abre el banco (`banco.tscn`).
4. Para la pantalla jugable, abrir `pantalla_jugable.tscn` y pulsar **F6**.

## Entrega 1 · Pruebas del banco

### Qué he cambiado

- `CajaRampa` → Physics Material Override → **Bounce** de 0 a **0,7**.
- `Soporte` y `Articulacion` subidos de y = 240 a **y = 170**. El brazo del péndulo pasa de 70 a 140 px.
- `CajaReposo` → **Can Sleep**: lo desactivé para la prueba 2 y lo volví a activar.

### Prueba 1 · La caja con Bounce a 0 y a 0,7

La fricción (0,4) y la rampa las dejé igual.

- **Bounce 0:** la caja cae en la rampa y no sube nada, como mucho se separa 2 px. Resbala despacio y se para a mitad de la rampa.
- **Bounce 0,7:** después del primer golpe sale despedida rampa abajo y llega a ir unos 24 px por encima de la rampa. Luego choca con el tope de la derecha, rebota unos 33 px hacia arriba y acaba abajo del todo, al lado del tope.

### Prueba 2 · La caja en reposo, con y sin Can Sleep

- **Con Can Sleep:** a los 0,57 s pone «Caja dormida». Al pulsar *Dar impulso* cambia a «Caja activa», la caja se mueve unos 27 px a la derecha y vuelve a dormirse 0,73 s después.
- **Sin Can Sleep:** aunque la caja está quieta, no llega a poner «Caja dormida» nunca, siempre sale «Caja activa». Estuve mirando 10 s.

### Prueba 3 · El péndulo antes y después de mover el punto de giro

| | Antes (y = 240) | Después (y = 170) |
|---|---|---|
| Brazo | 70 px | 140 px |
| Ángulo máximo | 51° | 36° |
| Se aparta a cada lado | 54 px | 83 px |
| Ida y vuelta | 1,8 s | 2,45 s |

Con el punto de giro más alto el péndulo se abre menos, pero como el brazo es más largo recorre más espacio y va más despacio.

## Entrega 2 · Pantalla jugable: «Lleva la caja»

### Cómo se juega

Abrir `pantalla_jugable.tscn` y pulsar **F6**.

| Tecla | Acción |
|---|---|
| ← → o A / D | Moverse |
| Espacio, W o ↑ | Saltar |
| R | Reiniciar |

Hay que empujar la caja naranja rampa arriba hasta la **META**. En lo alto de la rampa hay un péndulo: si te da, vuelves al principio, aunque la caja se queda donde estaba. Si le da a la caja, la tira hacia atrás. Truco: espera abajo de la rampa y sal cuando el péndulo empiece a volver desde la derecha.

### Ajustes que he usado

- **Fricción:** la caja tiene 0,6 y la rampa y el suelo tienen 1. Godot usa la más baja de las dos. Probé a soltar la caja a mitad de rampa: con 0,6 se queda quieta, con 0,4 baja 176 px y con 0,2 se va hasta abajo del todo.
- **Rebote:** la caja tiene Bounce 0. Con 0,7, cuando el péndulo le pegaba salía rebotando hasta la pared, y una vez llegó sola a la meta.
- **Punto de giro:** la articulación está en (560, 190), con un brazo de 200 px, para que el péndulo pase a la altura de la caja y del jugador en lo alto de la rampa. Probé con el punto de giro en y = 250, 190 y 130: cuanto más alto, más despacio va y más fácil es pasar. Lo dejé en 190 para que tenga algo de dificultad.
- **Otros:**
  - La caja tiene **Lock Rotation**, porque si no volcaba al empujarla por la rampa.
  - El péndulo tiene Damp 0 para que no se pare.

### Capas

| Capa | Nombre | Quién |
|---|---|---|
| 1 | escenario | suelo, rampa, plataforma y paredes |
| 2 | jugador | Jugador |
| 3 | cajas | Caja |
| 4 | pendulo | Pendulo |

- `Meta` es un Area2D que solo mira la capa **cajas**, así que el jugador no cuenta.
- `ZonaGolpe` es un Area2D dentro del péndulo que solo mira la capa **jugador**.
- El péndulo solo choca con las cajas, así que atraviesa la rampa y no se queda enganchado.

### Archivos

- `pantalla_jugable.tscn` + `pantalla_jugable.gd`: la pantalla, el tiempo, la meta y los golpes del péndulo.
- `jugador.gd`: movimiento, salto y empujar la caja. Un CharacterBody2D no empuja solo a un RigidBody2D, así que le doy un impulso con `apply_central_impulse()`.

## En mi juego

En Turbo Dash pondría un péndulo como barrera que cruce la recta de arriba. Con el punto de giro alto pasaría despacio y daría tiempo a esquivarlo; si lo bajo, va más rápido y la vuelta es más difícil. Así podría tener un modo fácil y otro difícil cambiando solo la altura de la articulación.
