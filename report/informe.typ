// ============================================================
// Título del informe
// Author: Nombre Apellido
// Purpose: Texto y estructura de un Informe de investigación LIDE. Esta
//   plantilla trae contenido de relleno: reemplázalo con el tuyo.
// Inputs:  estilo.typ, graficos.typ, data/ejemplo.csv
// Outputs: outputs/pdf/informe.pdf
// ============================================================

#import "estilo.typ": *
#import "graficos.typ": *

#let titulo = "Título del informe de investigación"
#let repositorio = "https://github.com/laboratoriolide/plantilla-informe-investigacion"

// La fecha fija hace que el PDF sea idéntico en cada compilación.

#set document(
  title: titulo,
  author: "Nombre Apellido",
  date: datetime(year: 2026, month: 1, day: 1),
)

#show: estilo.with("Título corto del informe")

#portada(
  "Informe de investigación LIDE · Mes 2026",
  titulo,
  [Una entradilla de tres o cuatro líneas: qué pregunta responde el informe, con qué datos y qué encuentra.],
  ("Nombre Apellido", "Datos: fuente de los datos", "Tema"),
)

= Resumen ejecutivo

El resumen ejecutivo dice lo más importante en un párrafo y entre cuatro y seis viñetas, cada una con una cifra.

- El hallazgo principal, con su cifra y su unidad.
- Un segundo hallazgo que matiza o compara al primero.
- Una implicación para quien toma decisiones.

= Pregunta y datos

Plantea la pregunta, describe la fuente y explica cómo se construyó cada variable. Las citas van entre corchetes con `#cita[1]`#cita[1] y las notas con `#nota(1)`#nota(1).

= Resultados

El gráfico 1 se dibuja en Typst desde `data/ejemplo.csv`, sin copiar ningún valor a mano.

#grafico(
  [Título del gráfico, con unidad y año],
  [Fuente: elaboración propia con datos de ejemplo.],
  barras("../data/ejemplo.csv"),
)

Comenta el gráfico en el texto: qué muestra, qué compara y qué conclusión sigue.

= Conclusiones

Cierra con tres o cuatro ideas y con lo que el análisis no permite afirmar.

= Datos y código

Los datos y el código para reproducir este informe están en #link(repositorio)[#repositorio].

#v(10pt)
#text(size: 10.5pt, weight: 700, fill: gris-titulo)[Notas]
#v(2pt)

+ Texto de la nota 1.

#v(8pt)
#text(size: 10.5pt, weight: 700, fill: gris-titulo)[Referencias]
#v(2pt)

+ Apellido, N. (2026). _Título de la obra_. Editorial. URL
