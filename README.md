# Kiosco · Stock y ventas

App web simple para controlar el stock y las ventas de un kiosco. Es un solo archivo (`index.html`), sin instalar nada: se abre en cualquier navegador, del celular o de la computadora.

## Qué hace
- **Productos**: alta, edición y baja, con costo, precio, stock y mínimo. Se venden por unidad o por peso (kg).
- **Vender**: buscar por nombre o código (sirve un lector de código de barras), armar el ticket y cobrar. Descuenta el stock solo. Los fiambres se cargan en gramos o por importe ("dame $2000 de jamón").
- **Stock bajo**: lista de productos por debajo del mínimo, con botón para reponer.
- **Resumen**: total vendido del día, ganancia estimada, medios de pago, productos más vendidos y opción de anular una venta.
- **Copias**: descargar y cargar una copia de seguridad (.json) y exportar a CSV para Excel.

## Importante
Los datos se guardan en el navegador de cada dispositivo (localStorage). No se sincronizan solos entre el celular y la compu: para pasarlos hay que descargar la copia en uno y cargarla en el otro.

## Publicarlo con GitHub Pages
En el repositorio: Settings → Pages → "Deploy from a branch" → rama `main`, carpeta `/ (root)`. Queda en `https://<usuario>.github.io/<repositorio>/`.
