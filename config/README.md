# Generación del informe (PDF y DOCX)

Requisitos: [Pandoc](https://pandoc.org) 3.x y [Typst](https://typst.app) (`brew install pandoc typst`).

Desde la raíz del repositorio:

```bash
pandoc -d config/pdf.yaml    # PDF con Typst
pandoc -d config/docx.yaml   # Word
```

Los archivos se generan en `dist/` (ignorada por git). En el DOCX, el índice se genera al abrirlo en Word: acepta actualizar los campos o haz clic derecho sobre el índice y elige "Actualizar campo".

## Configuración

- `inputs.yaml`: orden de los capítulos y opciones comunes. Al agregar un archivo en `report/`, súmalo aquí.
- `pdf.yaml` y `docx.yaml`: opciones de cada formato.
- `metadata.yaml`: metadatos y opciones de diseño.
- `filters/report.lua`: HTML de los capítulos, saltos de página, índice, portada e imágenes centradas.
- `typst/header.typ` y `reference.docx`: estilos del PDF y del Word.
- `typst/portada.typ`: molde de la portada UPC (posiciones, tamaños y fuente Aptos). El DOCX usa las mismas medidas en el filtro.

## Cómo se interpreta el Markdown

Los `.md` no necesitan atributos de Pandoc: se siguen viendo igual en WebStorm y GitHub.

- Todo lo que va antes del primer título `##` del informe (`01-front-page.md`) se arma como portada con el molde UPC, incluida la tabla HTML de integrantes.
- `04-content.md` no se incluye: el índice se genera en la posición de `toc.md`.
- `<div align="center">`, `<img>`, `<br>`, `<p><em>` y `<table>` se convierten a elementos de Pandoc. El `width` de un `<img>` se escala con `anchos-imagen.html-referencia` (por defecto 700 px = ancho completo).
- `<div style="page-break-after: always;"></div>` y `\newpage` generan un salto de página.
- Las capturas JPEG guardadas con extensión `.png` se pasan a Typst con su formato real.
- En `metadata.yaml`, `anchos-imagen.reglas` fija el ancho por nombre de archivo (por ejemplo, `mobile` para capturas móviles) y `salto-antes-de` define títulos que empiezan en página nueva, además de cada capítulo y del front matter.
