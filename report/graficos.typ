// Gráfico de barras horizontales de ejemplo, dibujado en Typst desde un CSV
// con las columnas grupo y valor. Cambia el archivo o las columnas para usarlo
// con tus datos; ningún valor del gráfico se escribe a mano.

#import "estilo.typ": rojo, azul-nota, gris-portada, gris-titulo

#let barras(archivo, maximo: 50) = {
  let filas = csv(archivo, row-type: dictionary)
  for (i, f) in filas.enumerate() {
    let valor = float(f.valor)
    grid(
      columns: (90pt, 1fr, 40pt),
      column-gutter: 8pt,
      align: horizon,
      align(right, text(size: 9.5pt, f.grupo)),
      align(left, block(width: 100%, height: 15pt, fill: gris-portada, radius: 3pt)[
        #align(left, block(width: valor / maximo * 100%, height: 15pt, radius: 3pt, fill: if i == 0 { rojo } else { azul-nota }))
      ]),
      text(size: 9.5pt, weight: 700, fill: gris-titulo, [#str(valor).replace(".", ",")]),
    )
    v(4pt)
  }
}
