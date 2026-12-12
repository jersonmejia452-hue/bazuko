# Bazuko para PC · Antes y después

Ocho entregas encadenadas a partir de [#172](https://github.com/juanagogo/bazuko/pull/172). La columna «Cambios propios» separa cada entrega de las anteriores. En GitHub, la vista general de archivos acumula lo que sigue pendiente en `develop`. Las imágenes proceden del juego durante el desarrollo. Las de la intro se extrajeron de los dos archivos de vídeo, y el interior definitivo del cambuche se capturó desde la copia compilada.

| PR | Qué cambia | Cambios propios | GitHub Actions |
| --- | --- | --- | --- |
| [#173](https://github.com/juanagogo/bazuko/pull/173) | Choques, defensa y peatones | [138 archivos](https://github.com/jersonmejia452-hue/bazuko/compare/38383bfc4dc069eaeb239ef7007bf4f9c7378928...26c36cd53366d11ae03d9183e02ebdca491c6f6c) | [`26c36cd5`](https://github.com/juanagogo/bazuko/actions/runs/48993359513/job/150692837310) |
| [#174](https://github.com/juanagogo/bazuko/pull/174) | Calles, personajes y cabina | [179 archivos](https://github.com/jersonmejia452-hue/bazuko/compare/26c36cd53366d11ae03d9183e02ebdca491c6f6c...77da14d18aa8515145a29237e6e2122deb94bfe0) | [`77da14d1`](https://github.com/juanagogo/bazuko/actions/runs/48993668623/job/150693745680) |
| [#175](https://github.com/juanagogo/bazuko/pull/175) | Intro de Bogotá | [13 archivos](https://github.com/jersonmejia452-hue/bazuko/compare/77da14d18aa8515145a29237e6e2122deb94bfe0...094651caa30df7e6bc908e2f328db72cfd8ed43a) | [`094651ca`](https://github.com/juanagogo/bazuko/actions/runs/48993674259/job/150693763968) |
| [#176](https://github.com/juanagogo/bazuko/pull/176) | Puertas, GPS, Metro y TransMi | [171 archivos](https://github.com/jersonmejia452-hue/bazuko/compare/094651caa30df7e6bc908e2f328db72cfd8ed43a...5911b03f4705e378bb75e58553826c6afe2c3cbe) | [`5911b03f`](https://github.com/juanagogo/bazuko/actions/runs/48993680630/job/150693785931) |
| [#177](https://github.com/juanagogo/bazuko/pull/177) | Parque y Portal | [61 archivos](https://github.com/jersonmejia452-hue/bazuko/compare/5911b03f4705e378bb75e58553826c6afe2c3cbe...87deea227a398966b811baaf89a64a428afbc8f1) | [`87deea22`](https://github.com/juanagogo/bazuko/actions/runs/48993685340/job/150693801415) |
| [#178](https://github.com/juanagogo/bazuko/pull/178) | Comedor y taller | [82 archivos](https://github.com/jersonmejia452-hue/bazuko/compare/87deea227a398966b811baaf89a64a428afbc8f1...2254c80fcd1ec22da5e0746c814dec4d4440f173) | [`2254c80f`](https://github.com/juanagogo/bazuko/actions/runs/48993691787/job/150693822558) |
| [#179](https://github.com/juanagogo/bazuko/pull/179) | Lluvia, andenes y cabina | [68 archivos](https://github.com/jersonmejia452-hue/bazuko/compare/2254c80fcd1ec22da5e0746c814dec4d4440f173...c396e846dd2ef89056a0f4a34de68cabd6866571) | [`c396e846`](https://github.com/juanagogo/bazuko/actions/runs/48993696895/job/150693840142) |
| [#180](https://github.com/juanagogo/bazuko/pull/180) | Cambuche y El Chato | [53 archivos](https://github.com/jersonmejia452-hue/bazuko/compare/c396e846dd2ef89056a0f4a34de68cabd6866571...2c62e76035291962d24e68e76c8d5bebd53a2b58) | [`2c62e760`](https://github.com/juanagogo/bazuko/actions/runs/48993702560/job/150693858041) |

**Integración de PC.** En el ensayo local sobre `develop` en `3efc37ecba45` se conservó el historial hasta [#172](https://github.com/juanagogo/bazuko/pull/172) y se incorporaron las ocho ramas en orden. Pasaron las 4.009 pruebas. La compilación generó los mismos 1.104 archivos que el ZIP, con idéntico contenido. Además, se ejecutaron 15 pruebas de navegador repartidas entre las ocho ramas.

**Si cambia la base.** [#155](https://github.com/juanagogo/bazuko/pull/155), [#156](https://github.com/juanagogo/bazuko/pull/156), [#157](https://github.com/juanagogo/bazuko/pull/157) y [#158](https://github.com/juanagogo/bazuko/pull/158) quedan fuera del ensayo. Cada uno se puede combinar por separado con ese `develop`, pero los cuatro presentan conflictos al cruzarlos con [#172](https://github.com/juanagogo/bazuko/pull/172) o con el cierre de la serie. Si entra alguno primero, hay que resolver los cruces y repetir las pruebas. Respecto de [#172](https://github.com/juanagogo/bazuko/pull/172), se suman dos archivos en conflicto, `docs/peatones-inteligencia.md` en el cruce con [#156](https://github.com/juanagogo/bazuko/pull/156) y `src/systems/StreetLife.js` con [#158](https://github.com/juanagogo/bazuko/pull/158).

## 1. Choques y defensa

El sedán conserva el golpe en la zona de contacto y el personaje acorta la distancia en el tercer golpe. Las dos pruebas repiten la escena a las 13 h en calidad Alta.

| Antes | Después |
| --- | --- |
| ![Frente intacto después del choque](https://raw.githubusercontent.com/jersonmejia452-hue/bazuko/b6181b2a8092fb7bca97c9794c7e7c8a6ab96329/docs/images/reacciones/sedan-antes.webp) | ![Capó abollado y parabrisas cuarteado](https://raw.githubusercontent.com/jersonmejia452-hue/bazuko/b6181b2a8092fb7bca97c9794c7e7c8a6ab96329/docs/images/reacciones/sedan-ahora.webp) |
| ![El puño queda delante del rival](https://raw.githubusercontent.com/jersonmejia452-hue/bazuko/b6181b2a8092fb7bca97c9794c7e7c8a6ab96329/docs/images/reacciones/contacto-antes.webp) | ![El apoyo adelanta el cuerpo y permite el contacto](https://raw.githubusercontent.com/jersonmejia452-hue/bazuko/b6181b2a8092fb7bca97c9794c7e7c8a6ab96329/docs/images/reacciones/contacto-ahora.webp) |

[Ver los 138 archivos de esta entrega](https://github.com/jersonmejia452-hue/bazuko/compare/38383bfc4dc069eaeb239ef7007bf4f9c7378928...26c36cd53366d11ae03d9183e02ebdca491c6f6c)

## 2. Fachadas y personajes

El acceso de San Martín gana un vestíbulo acristalado y buzones. En el mismo rostro, el pelo adquiere textura y los cambios de luz se leen en la piel y los ojos.

| Antes | Después |
| --- | --- |
| ![Entrada oscura del edificio San Martín](fachada-antes.webp) | ![Vidrio, marcos y buzones en la entrada](fachada-despues.webp) |
| ![Rostro inicial, cabello liso en bloque](retrato-antes.webp) | ![Piel iluminada y textura del pelo crespo](retrato-despues.webp) |

[Ver los 179 archivos de esta entrega](https://github.com/jersonmejia452-hue/bazuko/compare/26c36cd53366d11ae03d9183e02ebdca491c6f6c...77da14d18aa8515145a29237e6e2122deb94bfe0)

## 3. Intro de Bogotá

Dos instantes de la película a la misma marca de tiempo. A los 4,2 s se ve el Metro en el viaducto y a los 7,8 s pasa el articulado B12. La cámara y el cielo cambian con el nuevo montaje.

| Antes | Después |
| --- | --- |
| ![Metro a los 4,2 segundos en el montaje anterior](metro-antes.webp) | ![Metro a los 4,2 segundos con los vagones en la curva](metro-despues.webp) |
| ![B12 a los 7,8 segundos en el montaje anterior](transmi-antes.webp) | ![B12 a los 7,8 segundos con viajeros y cerros al fondo](transmi-despues.webp) |

[Ver los 13 archivos de esta entrega](https://github.com/jersonmejia452-hue/bazuko/compare/77da14d18aa8515145a29237e6e2122deb94bfe0...094651caa30df7e6bc908e2f328db72cfd8ed43a) · [Reproducir la intro de 26,4 segundos](https://raw.githubusercontent.com/jersonmejia452-hue/bazuko/094651caa30df7e6bc908e2f328db72cfd8ed43a/public/intro/bazuko.webm)

## 4. Viajes, puertas y retrovisores

Mira el retrovisor izquierdo del sedán al parar detrás de la buseta. En la misma posición y con el mismo encuadre, ahora se ve la calle detrás del carro.

| Antes | Después |
| --- | --- |
| ![Retrovisor izquierdo negro](espejos-antes.webp) | ![La calle se refleja en el espejo izquierdo](espejos-despues.webp) |

| Acceso por la otra puerta | Trayecto nocturno por el Metro |
| --- | --- |
| ![El pasajero abre la puerta lateral](puerta.webp) | ![Trayecto de Calle 26 a Calle 72](ventana.webp) |

[Ver los 171 archivos de esta entrega](https://github.com/jersonmejia452-hue/bazuko/compare/094651caa30df7e6bc908e2f328db72cfd8ed43a...5911b03f4705e378bb75e58553826c6afe2c3cbe)

## 5. El parque y el Portal

El Portal gana fachadas de ladrillo, balcones y oficinas. En la prueba de alcance a 60 Hz, el sedán rojo va a 12 m/s y el blanco a 1 m/s. Al cabo de medio segundo el blanco pasa de recorrer 43 cm a recorrer 1,31 m.

| Antes | Después |
| --- | --- |
| ![Bloques de oficinas grises frente al Portal](portal-antes.webp) | ![Fachadas de ladrillo, marcos y balcones](portal-despues.webp) |
| ![El carro de adelante avanza 43 cm](alcance-antes.webp) | ![El carro de adelante avanza 1,31 m con el impulso](alcance-despues.webp) |

[Ver los 61 archivos de esta entrega](https://github.com/jersonmejia452-hue/bazuko/compare/5911b03f4705e378bb75e58553826c6afe2c3cbe...87deea227a398966b811baaf89a64a428afbc8f1)

## 6. El comedor y el taller

Don Álvaro atiende el puesto del parque Tercer Milenio. En la gasolinera Los Barrios, Luz indica dónde detenerse y el tablero muestra las dos formas de pago.

| Antes | Después |
| --- | --- |
| ![Mostrador vacío en el parque](comedor-antes.webp) | ![Don Álvaro junto a la olla de sancocho](comedor-despues.webp) |
| ![La tienda de la estación de servicio](taller-antes.webp) | ![Luz atiende el taller al lado de la tienda](taller-despues.webp) |

[Ver los 82 archivos de esta entrega](https://github.com/jersonmejia452-hue/bazuko/compare/87deea227a398966b811baaf89a64a428afbc8f1...2254c80fcd1ec22da5e0746c814dec4d4440f173)

## 7. Lluvia, andenes y cabina

Un sedán pasa junto al andén a 11,9 m/s. El agua llega a los 0,45 s y el jugador se sacude. La segunda comparación muestra cómo se cerró el hueco al lado de los pedales del furgón.

| Antes | Después |
| --- | --- |
| ![Las ruedas salpican sin que el jugador reaccione](cuneta-antes.webp) | ![El jugador retira el cuerpo del chorro](cuneta-despues.webp) |
| ![La calle se ve junto a las rodillas](cabina-antes.webp) | ![El paso de rueda y el umbral cierran el hueco](cabina-despues.webp) |

[Ver los 68 archivos de esta entrega](https://github.com/jersonmejia452-hue/bazuko/compare/2254c80fcd1ec22da5e0746c814dec4d4440f173...c396e846dd2ef89056a0f4a34de68cabd6866571)

## 8. El cambuche y El Chato

En el mismo aguacero nocturno, la cabeza atravesaba el techo. Ahora el personaje se agacha y la cámara permite ver la cama y el interior. La segunda fila muestra el refugio a medio construir.

| Antes | Después |
| --- | --- |
| ![La cabeza sobresale del techo del cambuche terminado](cambuche-antes.webp) | ![El jugador queda bajo la lona sobre el colchón](cambuche-despues.webp) |
| ![El jugador atraviesa la lona con el cuerpo erguido](techo-antes.webp) | ![El personaje se inclina según la altura disponible](techo-despues.webp) |

[Ver los 53 archivos de esta entrega](https://github.com/jersonmejia452-hue/bazuko/compare/c396e846dd2ef89056a0f4a34de68cabd6866571...2c62e76035291962d24e68e76c8d5bebd53a2b58)
