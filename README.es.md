![Fury's Character Toolset](docs/images/banner.png)

# Fury's Character Toolset

Antes Fury's Character Tracker. Su carpeta en AddOns sigue siendo `FurysCharacterTracker`.

[English](README.md) | [Deutsch](README.de.md) | [Français](README.fr.md) | **Español** | [Русский](README.ru.md) | [日本語](README.jp.md) | [简体中文](README.zh.md)

**Sitio web:** guías, vídeos y novedades. [toolset.furyous.me](https://toolset.furyous.me/addons/character.html) (en inglés)

*Traducción automática del README en inglés. Si hay diferencias, vale el original en inglés. El addon muestra sus textos en el idioma de tu cliente del juego.*

**Aviso sobre IA:** El código de este addon se escribió con la ayuda de IA, a partir de mis diseños e indicaciones. Pruebo cada versión en el juego con mis propios personajes antes de publicarla, y me encargo de mantenerlo.

<!-- md-only -->
**Todos los personajes de todas tus cuentas, en un solo lugar.**
<!-- /md-only -->

Este addon pone todos tus personajes en un gran tablero. Puedes ver quién tiene aún encargos por hacer hoy, qué investigación ha terminado, cuánto oro tiene cada uno, qué líneas de habilidades están al máximo y mucho más. No tienes que iniciar sesión con cada personaje para comprobarlo. Lo lee todo directamente del juego, por sí solo.

**Tutorial en vídeo:** mira cómo funciona todo en mi vídeo. [Verlo en YouTube](https://youtube.com/live/-1_m0ytWAD0) (en inglés).

## Lo que necesitas

Necesitas tres pequeñas bibliotecas. Son gratuitas, y el addon no se carga sin ellas. Busca cada una en Minion e instálala.

- [LibAddonMenu-2.0](https://www.esoui.com/downloads/info7-LibAddonMenu.html) (versión 43 o más reciente). Crea la página de ajustes.
- [LibFury](https://www.esoui.com/downloads/info5161-LibFury.html) (2026.12.29.08 o posterior). Contiene el aspecto, las ventanas emergentes y las ventanas de ajustes que comparten todos los addons de Fury.
- [LibAsync](https://www.esoui.com/downloads/info2125-LibAsync.html) (3.1.6 o más reciente), de votan, Sharlikran y Dack. Reparte el trabajo del addon para que tu juego siga fluido.

El addon está hecho para teclado y ratón. No está diseñado ni probado para el modo mando.

## Tus primeros cinco minutos

1. Instala el addon y las tres bibliotecas, y luego inicia el juego.
2. Inicia sesión con uno de tus personajes.
3. Escribe `/fct` en el chat y pulsa Enter. Se abre el tablero.
4. La primera vez se abre también la guía **Empieza aquí**. Síguela. Dura unos dos minutos.
5. Ahora inicia sesión una vez con cada uno de tus otros personajes. Unos segundos con cada uno bastan. Aparecen en el tablero.

Eso es todo. A partir de ahora el tablero se actualiza solo mientras juegas.

## La guía Empieza aquí

Empieza aquí es una guía corta con los interruptores reales del addon. Lo que ajustas en la guía queda ajustado de verdad. Tiene 6 pasos y lleva unos 2 minutos.

- Se abre sola la primera vez que abres el tablero.
- **Atrás**, **Siguiente** y **Saltar** están abajo. **Saltar** cierra la guía para siempre, la X solo por ahora. Haz clic en un punto para ir a cualquier paso.
- Nada se activa solo. Algunos interruptores llevan la marca **(recomendado)** como buen primer intento, pero cada uno sigue desactivado hasta que haces clic en él.
- El último paso muestra qué está activado y qué no.
- El primer y el último paso tienen un botón para el vídeo de introducción.
- ¿Otra vez? Haz clic en **Empieza aquí** en la barra de título del tablero, o escribe `/fct start`.

Los 6 pasos:

1. **Te damos la bienvenida a Fury's Character Toolset**: Todos tus personajes en un solo tablero. Mira quién tiene encargos por hacer y qué investigación ha terminado.
2. **Ábrelo y llénalo**: El tablero es la ventana con todos tus personajes.
3. **¿Qué queda por hacer hoy?**: La pestaña Diario lo responde. Cada fila es un personaje.
4. **Léelo, ordénalo, hazlo tuyo**: Los colores te dicen qué está hecho. Con uno o dos clics encuentras lo que necesitas.
5. **Deja que te avise**: El addon puede escribir una línea en el chat cuando algo está listo.
6. **Todo listo**: Buen trabajo. Esto es lo que has activado.

## Cómo abrir el tablero

- Escribe `/fct` y pulsa Enter.
- O asigna una tecla: pulsa Esc, haz clic en **Controles** y luego en **Fury's Addons**. En **Fury's Character Toolset**, haz clic en la casilla vacía junto al tablero y pulsa una tecla. Ahí también puedes asignar teclas para la tarjeta para presumir y los temporizadores de investigación.
- Escribe `/fct` seguido del nombre de una pestaña para abrir esa pestaña directamente, por ejemplo `/fct daily` o `/fct wallet`.

## Cómo leer el tablero

Cada fila es un personaje. Cada pestaña de arriba es un tema distinto.

- **Casilla violeta**: al máximo. Ahí no queda nada por hacer.
- **Barra detrás de un número**: cuánto has avanzado. Una barra larga significa casi terminado.
- **Guion tenue**: aún sin empezar.
- **Azul**: algo que has elegido tú, como un rol.
- **Ámbar**: algo te espera, como una investigación terminada.

Más cosas que puedes hacer:

- Pasa el cursor sobre cualquier celda, título de columna, pestaña o botón. Aparece un pequeño recuadro que lo explica.
- Haz clic en el título de una columna para ordenar por ella. Haz clic otra vez para invertir el orden. Un tercer clic vuelve a tu propio orden.
- Haz clic en el nombre de un personaje para ver todo lo guardado sobre él.
- Clic derecho en una fila para su menú: detalles, subir o bajar, añadir una nota, copiar para Discord o quitarlo.
- La fila de abajo cuenta cuántos personajes tienen cada columna al máximo. En Monedero y PC y en Progreso las suma.
- Las filas tenues de abajo son personajes aún sin leer. Inicia sesión una vez con ellos.
- Escribe en la casilla **Buscar** bajo el tablero para mostrar solo las filas que coinciden: un nombre, o cualquier cosa que diga una columna de esa pestaña.
- Arrastra el borde del tablero para hacerlo más grande o más pequeño.

## Qué muestra cada pestaña

- **Resumen**: el vistazo rápido. Cuántas líneas de habilidades de cada tipo están al máximo, además de puntos de habilidad, investigación, compañeros, equitación, puntos de logro y horas jugadas.
- **Clase**: nivel, raza, alianza y las tres líneas de habilidades de clase que usa cada personaje. Si usas subclases, también lo muestra. Pasa el cursor sobre una línea para ver de qué clase viene. **Arquetipo** dice Pura o Subclase. Un arquetipo de clase pura recibe la maestría de clase. Con subclase se pierde.
- **Armas, Armadura, Gremios y AvA, Mundo, Artesanía**: el rango de cada línea de habilidades.
- **Investigación**: rasgos de artesanía conocidos en Herrería, Sastrería, Carpintería y Joyería, ranuras de investigación en uso y el tiempo hasta que termine la siguiente investigación. Pasa el cursor sobre un oficio para ver qué se está investigando y cada rasgo que aún falta. Los temporizadores cuentan para todos los personajes, no solo para el que estás usando.
- **Diario**: lo que cada personaje aún puede hacer hoy. Encargos de artesanía (empezados, listos para entregar o hechos), la siguiente lección de equitación, ranuras de investigación libres, y la primera mazmorra aleatoria, campo de batalla y partida de Tales of Tribute del día (esas dan una gran bonificación). La línea sobre el tablero muestra tus empeños diarios y semanales. Los encargos se reconocen en todos los idiomas del juego.
- **Semanal**: las clasificaciones semanales. Primero la prueba de esta semana (algunas semanas una arena de grupo) y la arena de esta semana, con los nombres que usa el juego. Luego el Archivo Infinito (en solitario y en dúo), los campos de batalla y el nivel de recompensa en tu campaña principal de Cyrodiil. Cada fila muestra quién hizo qué esta semana. La fila de abajo es la mejor puntuación y puesto de tu cuenta. Una clasificación guarda una puntuación por cuenta, y las recompensas son para los 500 primeros. **Ámbar** significa una puntuación fuera de los 500 primeros, para que sepas qué partida repetir. La línea sobre el tablero cuenta el tiempo hasta el reinicio semanal. Todo se borra solo cuando empieza una nueva semana.
- **Colecciones**: recetas, planos de mobiliario, motivos, escribanía, equitación, compañeros y tiempo jugado.
- **Puntos de habilidad**: dónde están los puntos de habilidad que te faltan. Fragmentos celestes (pasa el cursor sobre la celda para ver qué zonas aún tienen alguno), eventos de grupo de mazmorras públicas y rango de la Guerra de Alianzas.
- **Monedero y PC**: oro, Tel Var, puntos de alianza, vales de encargo y espacio en la bolsa por personaje, con totales. También los puntos de campeón gastados en cada árbol. La línea sobre el tablero muestra tu banco y lo que comparte toda la cuenta, como cristales de transmutación, llaves de los Intrépidos, sellos de empeño y gemas de corona.
- **Progreso**: lo que cada personaje ha ganado en los últimos 7 y 30 días: oro, horas jugadas, puntos de habilidad, puntos de logro y rasgos. El addon guarda una línea por cada día que juegas con un personaje, así que las cifras aparecen a partir de tu segundo día.
- **Roles y equipo**: haz clic en una celda azul para elegir un rol (Tanque, Sanador, DPS, dos cualesquiera o los tres), el tipo de equipo para DPS y para tanque o sanador (Conjunto de prueba, Conjunto fabricado, Conjunto de mundo, Mixto, Ninguno) y una raza prevista. **Lleva puesto** muestra los conjuntos que llevaba el personaje la última vez que se leyó (pasa el cursor sobre la celda para ver cada ranura). **Nota** es para cualquier cosa que quieras recordar.

## Los botones bajo el tablero

- **Temporizadores de investigación** (`/fct timers`, o una tecla): cada investigación en curso, una línea cada una, la más próxima primero. Las investigaciones terminadas y las ranuras libres están arriba en ámbar.
- **Tarjeta para presumir** (`/fct brag`, o una tecla): tus mejores cifras en una pantalla, hecha para una captura. Horas jugadas, puntos de campeón, puntos de habilidad, líneas de habilidades al máximo, rasgos investigados, grandes maestros artesanos, escribanía, compañeros, equitación, piezas de conjunto, estilos de atuendo y los roles que juegas en cada clase.
- **Copiar para Discord**: la pestaña que estás viendo, como texto. Se abre ya seleccionada. Pulsa Ctrl+C y pégala donde quieras. Para un solo personaje, haz clic derecho en su fila.
- **Exportar a Excel** (`/fct export`): mira Herramientas de Windows más abajo.
- **Leer este personaje** (`/fct scan`): vuelve a leer ahora mismo el personaje con el que estás.

## Tus otras cuentas

La lista desplegable de abajo a la izquierda del tablero, bajo las filas, elige qué cuenta y servidor estás viendo. Todas las cuentas que juegan en este PC guardan en el mismo archivo, así que cada una aparece después de iniciar sesión una vez con el addon activado. Otra cuenta muestra lo que guardó la última vez que cerró sesión.

**¿Juegas con dos ventanas del juego a la vez?** El juego guarda un archivo por addon para todo el PC. Cada ventana del juego lo lee al iniciar sesión y lo escribe al cerrar sesión, así que gana la que guarda la última. El progreso de la otra ventana desde su inicio de sesión se pierde. Esto pasa con todos los addons que guardan datos entre cuentas. Deja que una ventana cierre sesión antes de que la otra la inicie.

## Avisos

El addon puede avisarte en el chat cuando termina una investigación o una lección de equitación está lista, en cualquier personaje de cualquier cuenta de este PC. También puede darte una línea al iniciar sesión con todo lo que terminó mientras no estabas. Empiezan desactivados. Actívalos en la guía Empieza aquí o en los ajustes. `/fct alerts on` y `/fct alerts off` activan o desactivan los dos avisos a la vez. Con más de una cuenta, en los ajustes también puedes elegir qué cuentas incluyen las líneas.

## Ajustes

Ábrelos con el engranaje de arriba del tablero, o en Ajustes > Complementos > Fury's Character Toolset, o con `/fct settings`. Cada función tiene su propio recuadro. Haz clic en un recuadro para abrirlo.

- **Avisos mientras juegas**: los avisos de investigación y equitación, el resumen al iniciar sesión, y cuánto hablan. Con más de una cuenta en este PC, una casilla por cuenta: una cuenta que desmarcas queda fuera de los avisos y del resumen, y sigue en el tablero.
- **Tablero**: abrir el tablero cada vez que inicias sesión, y devolver todas las ventanas al centro de la pantalla.
- **Pestañas que seguir**: desmarca una pestaña que nunca usas. Sale del tablero y, tras recargar, el addon deja de leer lo que solo necesita esa pestaña. Todas las pestañas empiezan activadas.
- **Personajes que seguir**: desmarca un personaje que no quieras en el tablero. No se lee cuando inicias sesión con él. Todos los personajes empiezan activados.
- **Herramientas de Windows**: conseguir las herramientas, exportar a Excel y cómo funciona el visor sin conexión.
- **Mensajes del chat**: cuántas líneas de chat escriben los addons de Fury: Todo, Solo lo importante o Nada.
- **Tema**: el tema de Fury (azul marino y violeta) o el tema de ESO (el aspecto del juego). Vale para todos los addons de Fury a la vez y se ve tras recargar.
- **Fichas del Command Center**: solo con Fury's Command Center instalado. Dice dónde se activan las fichas de este addon.

## Herramientas de Windows (opcionales, descarga aparte)

El visor sin conexión y la exportación a Excel funcionan fuera del juego, así que no van en la descarga del addon. Están en [Fury's Tools](https://toolset.furyous.me/windows-tools/), un solo programa gratuito de Windows para todos los addons de Fury. No lo necesitas para usar el tablero.

1. En el juego, haz clic en **Descargar Fury's Tools** en los ajustes, o escribe `/fct tools`. El juego pregunta antes de abrir tu navegador.
2. Abre Fury's Tools y activa **Character Toolset**. Cada herramienta empieza desactivada.
3. El juego solo guarda cuando cierras sesión o escribes /reloadui. Haz una de las dos cosas primero.

**Visor sin conexión.** Haz clic en **Open board** en Fury's Tools. El mismo tablero se abre en tu navegador web con el juego cerrado, para todas las cuentas y servidores de este PC. Tiene todas las pestañas, Empieza aquí, los temporizadores de investigación, la tarjeta para presumir, los detalles y Copiar para Discord.

**Exportar a Excel.** La forma fácil: haz clic en **Export to Excel** en Fury's Tools. La otra forma: activa allí una vez **Character Toolset Auto Export**. Después, haz clic en **Exportar a Excel** en el tablero. La interfaz se recarga y unos segundos después `ESO Characters.csv` está en Documents\Elder Scrolls Online, con una fila por personaje de todas las cuentas.

En un Mac, o sin las herramientas: las filas de exportación están en el archivo de datos guardados, como líneas que empiezan por `FCT|`, separadas por tabuladores.

## Comandos

- `/fct` abre o cierra el tablero
- `/fct start` la guía Empieza aquí
- `/fct guide` cómo funciona el tablero, en una página
- `/fct daily`, `/fct wallet`, etc.: abre esa pestaña (`traits` para Investigación, `points` para Puntos de habilidad, `sets` para Roles y equipo)
- `/fct brag` la tarjeta para presumir
- `/fct timers` la ventana de temporizadores de investigación
- `/fct research` ranuras de investigación y temporizadores, en el chat
- `/fct unread` personajes nunca leídos, leídos por una versión anterior o sin leer en 7 días (`/fct unread 30` para 30 días)
- `/fct alerts on` u `off` los avisos de investigación y equitación
- `/fct scan` vuelve a leer este personaje ahora
- `/fct export` exporta a Excel
- `/fct settings` la página de ajustes
- `/fct tools` consigue Fury's Tools para Windows
- `/fct ids` los números de ID propios del juego para las líneas de habilidades seguidas y las misiones de compañeros (para traductores)

## Preguntas

**Falta un personaje.** Inicia sesión una vez con él con el addon activado. Si lo quitaste antes, vuelve a activarlo en los ajustes de Character Toolset > Personajes que seguir.

**Las cifras son antiguas.** Un personaje solo se actualiza cuando inicias sesión con él. Los temporizadores de investigación y equitación siguen contando para todos.

**¿Cómo se cuentan los puntos de habilidad?** Los puntos gastados, como los cuenta el juego (las habilidades de subclase cuestan el doble), más los puntos aún sin gastar. Lo máximo que puedes tener es 586.

**Mi línea de vampiro u hombre lobo ha desaparecido en el juego pero sigue en el tablero.** El juego oculta esas líneas cuando te curas, así que el tablero conserva el mejor rango que ha visto.

**¿Por qué la Guerra de Alianzas muestra solo una línea?** Muestra Asalto. Apoyo sube de rango con ella. Del mismo modo, Antigüedades muestra Excavación, y Videncia sube de rango con ella.

**¿Cuándo cuenta un compañero?** El compañero se comparte en toda tu cuenta, pero cada personaje tiene que terminar la primera misión del compañero para usarlo. Cuenta una vez hecha esa misión con ese personaje, o una vez que has llamado a ese compañero con ese personaje. El nivel y la relación se guardan mientras el compañero está fuera.

**¿Qué muestra Lleva puesto?** Lo que llevaba el personaje la última vez que se leyó. El addon nunca cambia tu equipo.

**¿Qué cuenta Pruebas?** Las misiones de prueba entregadas en los últimos 7 días.

**¿Escribanía y motivos?** Escribanía cuenta los grimorios y escrituras conocidos. Motivos cuenta los estilos conocidos por completo, con el recuento propio del juego. Puede diferir en uno o dos de addons de artesanía que cuentan los capítulos a mano.

**¿Funciona en mi idioma?** Sí. Las líneas de habilidades, los encargos y las misiones de compañeros se reconocen por los números de ID propios del juego, así que funciona en cualquier idioma del juego. Los nombres del tablero están en inglés.

**He cambiado el nombre de un personaje.** Conserva su fila. Para quitar un personaje borrado, haz clic derecho en él y elige Quitar.

**¿Ralentiza mi juego?** Lo lee todo una vez después de iniciar sesión, y luego solo lo que ha cambiado. Nunca lee durante el combate, y una ráfaga de cambios cuenta como uno.

## Opcional: Fury's Command Center

Con [Fury's Command Center](https://www.esoui.com/downloads/info5131.html) instalado, este addon muestra cifras en la barra del Command Center y una tarjeta en su ventana. Los encargos abiertos hoy y los empeños diarios pendientes están activados desde el principio. **Listo para ti** (actívalo en los ajustes del Command Center) cuenta los personajes con una ranura de investigación libre, lecciones de equitación listas, recompensas diarias esperando, personajes con puntos de habilidad por gastar y semanales pendientes. Pasa el cursor sobre él para ver la lista. Con la bandeja de entrada del Command Center activada, los avisos de investigación y equitación también dejan una línea allí.

## Datos guardados

`SavedVariables\FurysCharacterTracker.lua`. Un archivo para todo tu PC, separado para NA y EU. Nada sale de tu PC.

## Más de Fury

- [Fury's Account Sync](https://www.esoui.com/downloads/info5106.html): haz que tus otras cuentas de este PC coincidan con la principal: ajustes, teclas, ajustes de addons y builds.
- [Fury's Addon Test Bench](https://www.esoui.com/downloads/info5329-FurysAddonTestBench.html) (alfa): para autores de addons y curiosos: qué addon lanza errores y cuál cuesta tiempo.
- [Fury's Armory Toolset](https://www.esoui.com/downloads/info5236-FurysArmory.html): más builds que huecos tiene la armería: variaciones ilimitadas de habilidades, barras, atributos, equipo y puntos de campeón, cargadas con una lista de comprobación paso a paso.
- [Fury's Command Center](https://www.esoui.com/downloads/info5131.html): una pequeña tira de contadores en vivo de todos tus addons de Fury (solicitudes, alertas de banco, encargos, espacio en la bolsa y más), y una ventana con una tarjeta para cada uno.
- [Fury's DPS Toolset](https://www.esoui.com/downloads/info5271-FurysDPSToolset.html) (beta): para DPS: una barra de rotación que muestra tu siguiente habilidad, una repetición de tu rotación después de cada combate, y dos hojas que dicen qué corregir primero.
- [Fury's Guild Toolset](https://www.esoui.com/downloads/info5063.html): la caja de herramientas de un oficial: alertas de banco, informes de miembros e inactividad, totales semanales del comerciante, sorteos, inscripciones a eventos y reclutamiento.
- [Fury's Healer Toolset](https://www.esoui.com/downloads/info5265.html) (beta): para sanadores: las ventajas del grupo de un vistazo, alertas de lo que el grupo necesita, y un desglose de cada combate y cada muerte.
- [Fury's Inventory Toolset](https://www.esoui.com/downloads/info5099.html): cada objeto que tienes en una sola lista, entre todos tus personajes, el banco y tus casas, con exportación a Excel.
- [Fury's Quality of Life](https://www.esoui.com/downloads/info5115.html): un addon lleno de pequeñas ayudas: tareas hechas por ti, alertas a tiempo, menos ventanas de confirmación, barras y ventanas propias, y un chat con memoria.
- [Fury's Tank Toolset](https://www.esoui.com/downloads/info5134-FurysTankTools.html): para tanques: un aviso cuando tu objetivo no está provocado, una lista de provocaciones con temporizadores, un medidor, tu mitigación frente a los límites, y un desglose completo de cada combate que guardes.

Todos gratis en ESOUI y en Minion.

<!-- md-only -->
## Descargas

- El addon: [ESOUI](https://www.esoui.com/downloads/info5078.html) o Minion.
- El visor sin conexión y la exportación a Excel: [Fury's Tools](https://toolset.furyous.me/windows-tools/), un programa gratuito para Windows para todos los addons de Fury.

## Licencia

Licencia: libre de usar y compartir con fines no comerciales bajo la [PolyForm Noncommercial License 1.0.0](LICENSE). Venderlo, o cualquier otro uso comercial, necesita una licencia aparte mía: abre una incidencia aquí en GitHub o envíame un mensaje privado en ESOUI.

## Disclaimer

This Add-on is not created by, affiliated with or sponsored by ZeniMax Media Inc. or its affiliates. The Elder Scrolls® and related logos are registered trademarks or trademarks of ZeniMax Media Inc. in the United States and/or other countries. All rights reserved.
