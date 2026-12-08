# Plantilla: Informe de investigación LIDE

Plantilla en Typst para un Informe de investigación LIDE de 8 a 12 páginas:
portada, resumen ejecutivo, secciones, gráficos dibujados desde un CSV, notas y
referencias. Usa el estilo del
[primer informe de la serie](https://github.com/laboratoriolide/informe-enighur).

## Cómo usarla

1. En GitHub, pulsa **Use this template** para crear tu repositorio.
2. Instala [Typst](https://typst.app/) 0.15 o posterior.
3. Edita `report/informe.typ` (texto) y `data/ejemplo.csv` (datos).
4. Compila el PDF desde la raíz:

```text
typst compile --root . --font-path report/recursos report/informe.typ outputs/pdf/informe.pdf
```

## Contenido

```text
report/informe.typ     Texto y estructura (contenido de relleno)
report/estilo.typ      Diseño: portada, colores, tipografía, pie de página
report/graficos.typ    Gráfico de barras de ejemplo, dibujado desde un CSV
report/recursos/       Fuente Montserrat (licencia OFL) y logo de LIDE
data/ejemplo.csv       Datos de ejemplo (columnas grupo y valor)
outputs/pdf/           PDF generado (se versiona)
```

El PDF es idéntico en cada compilación porque `informe.typ` fija la fecha del
documento. Cámbiala al publicar.

## Licencias

Código: [MIT](LICENSE). Texto y figuras: [CC BY-NC 4.0](LICENSE-content).
Fuente Montserrat: SIL Open Font License (`report/recursos/Montserrat-OFL.txt`).
El nombre y los logotipos de LIDE tienen todos los derechos reservados: quita
`logo-lide.png` si publicas fuera de LIDE.
