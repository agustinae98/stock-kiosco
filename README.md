# Kiosco · Stock y ventas

App web simple para controlar el stock y las ventas de un kiosco. Es un solo archivo (`index.html`), sin instalar nada: se abre en cualquier navegador, del celular o de la computadora.

## Qué hace
- **Productos**: alta, edición y baja, con costo, % de ganancia, precio, stock y mínimo. Con el costo y el % calcula el precio de venta (o al revés), y muestra cuánto se gana por cada producto. Se venden por unidad o por peso (kg).
- **Vender**: buscar por nombre o código (sirve un lector de código de barras), armar el ticket y cobrar. Descuenta el stock solo. Los fiambres se cargan en gramos o por importe ("dame $2000 de jamón").
- **Stock bajo**: lista de productos por debajo del mínimo, con botón para reponer.
- **Resumen**: total vendido del día, ganancia estimada (total y por producto), medios de pago, productos más vendidos y opción de anular una venta.
- **Facturas**: sacás una foto (o elegís el PDF) de la factura del proveedor y el sistema lee proveedor, CUIT, número, fecha, productos, cantidades y montos. Después aparece una pantalla de revisión donde se puede corregir todo, elegir a qué producto corresponde cada renglón (o crear uno nuevo) y poner el precio de venta. Recién al tocar "Validar y cargar stock" se suma el stock, se actualizan costos y precios, y la compra queda registrada para ese proveedor. También se pueden anular compras.
- **Aumentos de costo**: al revisar una factura, si un producto llega más caro (o más barato) que la última vez, avisa cuánto subió en pesos y en %, y calcula a cuánto venderlo para mantener el mismo % de ganancia (con el precio redondeado a $10 y un botón para usarlo). En Facturas queda el historial de aumentos y un aviso si algún producto quedó vendiéndose por debajo de lo que conviene.
- **Copias**: descargar y cargar una copia de seguridad (.json) y exportar a CSV para Excel.

## Demo
Para mostrar la app sin usuario ni contraseña, se abre la dirección con `?demo` al final (por ejemplo `https://stock-kiosco-xi.vercel.app/?demo`). Arranca con productos y ventas de ejemplo, trae una factura de ejemplo en PDF (`factura-ejemplo.pdf`) para descargar y volver a subir en **Facturas**, y guarda todo solo en el navegador de quien la prueba: nunca se conecta a la nube ni toca los datos reales del kiosco. El botón "Volver a los datos de ejemplo" la deja como al principio.

## Dónde se guardan los datos
- **Con la nube (Supabase)**: los datos quedan en una base de datos online y se comparten entre el celular y la compu. Se entra con email y contraseña. Si se corta internet, la app sigue funcionando y sube los cambios cuando vuelve la conexión. Si dos dispositivos venden a la vez, se combinan las ventas y el stock en vez de pisarse.
- **Sin configurar la nube**: los datos quedan solo en el navegador de ese dispositivo (como en la primera versión).

### Configurar la nube
1. Crear un proyecto gratis en [supabase.com](https://supabase.com).
2. En **SQL Editor**, pegar y ejecutar [`supabase.sql`](supabase.sql).
3. En **Authentication → Users**, crear el usuario del kiosco (con *Auto Confirm User*) y desactivar *Allow new users to sign up*.
4. Poner la **Project URL** y la **publishable key** en `NUBE_CONFIG`, dentro de `index.html`. Son datos públicos: la seguridad la dan las reglas de la tabla, que dejan a cada usuario ver solo lo suyo.

La primera vez que un dispositivo entra a la cuenta, los datos que ya tenía se suben a la nube.

## Lectura de facturas
- Funciona en el navegador con [Tesseract.js](https://github.com/naptha/tesseract.js) (OCR) y [pdf.js](https://mozilla.github.io/pdf.js/). La primera vez necesita internet para descargar el lector (unos 15 MB); después queda en la caché del navegador.
- Los PDF de factura electrónica se leen directo, sin OCR, y salen casi perfectos. Las fotos dependen de la luz y del enfoque: siempre conviene revisar.
- El sistema recuerda cómo escribe cada proveedor el nombre de un producto, así la próxima factura lo relaciona solo.
- La imagen de la factura no se guarda, solo los datos validados.

## Entornos
- **Producción**: rama `main`. Es lo que usa el kiosco, con los datos reales en Supabase.
- **Pruebas (dev)**: rama `dev`. Las vistas previas de Vercel muestran la app con la barra naranja "PRUEBAS" y usan otro proyecto de Supabase (o solo el navegador si no está configurado), así un error nunca toca el stock real.

La app elige el entorno según la dirección: solo las de `PRODUCCION_HOSTS` (en `index.html`) usan los datos reales. Flujo: cambio en `dev` → probar en la vista previa → si anda bien, pasar a `main`.

## Publicarlo con GitHub Pages
En el repositorio: Settings → Pages → "Deploy from a branch" → rama `main`, carpeta `/ (root)`. Queda en `https://<usuario>.github.io/<repositorio>/`.
