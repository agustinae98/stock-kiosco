# Kiosco · Stock y ventas

App web simple para controlar el stock y las ventas de un kiosco. Es un solo archivo (`index.html`), sin instalar nada: se abre en cualquier navegador, del celular o de la computadora.

## Qué hace
- **Productos**: alta, edición y baja, con costo, precio, stock y mínimo. Se venden por unidad o por peso (kg).
- **Vender**: buscar por nombre o código (sirve un lector de código de barras), armar el ticket y cobrar. Descuenta el stock solo. Los fiambres se cargan en gramos o por importe ("dame $2000 de jamón").
- **Stock bajo**: lista de productos por debajo del mínimo, con botón para reponer.
- **Resumen**: total vendido del día, ganancia estimada, medios de pago, productos más vendidos y opción de anular una venta.
- **Facturas**: sacás una foto (o elegís el PDF) de la factura del proveedor y el sistema lee proveedor, CUIT, número, fecha, productos, cantidades y montos. Después aparece una pantalla de revisión donde se puede corregir todo, elegir a qué producto corresponde cada renglón (o crear uno nuevo) y poner el precio de venta. Recién al tocar "Validar y cargar stock" se suma el stock, se actualizan costos y precios, y la compra queda registrada para ese proveedor. También se pueden anular compras.
- **Copias**: descargar y cargar una copia de seguridad (.json) y exportar a CSV para Excel.

## Importante
Los datos se guardan en el navegador de cada dispositivo (localStorage). No se sincronizan solos entre el celular y la compu: para pasarlos hay que descargar la copia en uno y cargarla en el otro.

## Lectura de facturas
- Funciona en el navegador con [Tesseract.js](https://github.com/naptha/tesseract.js) (OCR) y [pdf.js](https://mozilla.github.io/pdf.js/). La primera vez necesita internet para descargar el lector (unos 15 MB); después queda en la caché del navegador.
- Los PDF de factura electrónica se leen directo, sin OCR, y salen casi perfectos. Las fotos dependen de la luz y del enfoque: siempre conviene revisar.
- El sistema recuerda cómo escribe cada proveedor el nombre de un producto, así la próxima factura lo relaciona solo.
- La imagen de la factura no se guarda, solo los datos validados.

## Publicarlo con GitHub Pages
En el repositorio: Settings → Pages → "Deploy from a branch" → rama `main`, carpeta `/ (root)`. Queda en `https://<usuario>.github.io/<repositorio>/`.
