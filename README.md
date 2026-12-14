# Tienda de ropa en línea KUMAFU

![Logo tienda](imagenes/slogan%20tienda.jpeg)

## Miembros del grupo L1-DF-AM-1 (2026)

1. Moguel Prado, José
2. Lázaro Marín, Rubén
3. Ramírez Fabra, Javier
4. Sicard Muñoz, Carlos

## 1. Introducción al problema

Este proyecto tiene como objetivo diseñar y desarrollar el sistema de información de KUMAFU, una tienda en línea y con comercios físicos especializada en la venta de ropa, calzado y complementos (como sudaderas, camisetas, pantalones, zapatillas y accesorios). El negocio busca digitalizar y automatizar su proceso de venta, la gestión de su catálogo, locales y empleados, y mejorar la experiencia de compra de los clientes a través de una interfaz web.

La tienda contará con:

1. Gestión de usuarios (clientes y empleados) y de la red de locales físicos (comercios y almacenes) distribuidos por ciudades y comunidades autónomas.
2. Un catálogo de productos organizados por categoría, temporada, colores y tallas con control de stock y ofertas temporales.
3. Gestión integral de pedidos, pagos, devoluciones y valoraciones/reseñas.

### Situación actual y problemas detectados

El principal problema de la gestión actual de la tienda son los cuellos de botella operativos, que dificultan su crecimiento y escalabilidad.

1. **Falta de trazabilidad de las ventas:** No hay un proceso claro para hacer seguimiento de los pedidos desde su realización hasta su envío, entrega o cancelación, ni control sobre qué empleado gestiona cada pedido.
2. **Gestión manual de pagos y deudas:** El registro de pagos, el cálculo del importe pendiente y el control de la deuda acumulada por cliente carecen de automatización y de trazabilidad financiera.
3. **Gestión ineficiente de las devoluciones:** El proceso no está definido con suficiente claridad, lo que puede generar conflictos con los plazos de solicitud y los reembolsos.
4. **Falta de valoraciones y control de stock:** La tienda no dispone de un sistema integrado para conocer la satisfacción de los clientes con los pedidos y comercios físicos, ni para controlar con precisión la disponibilidad de cada producto por talla.

### Expectativas y solución propuesta

Para resolver estas carencias, se desarrollará un sistema integral que cubra el ciclo de vida completo de la compra y la gestión interna. La solución incluirá:

- **Gestión de usuarios, locales y catálogo:** Los usuarios registrados podrán consultar un catálogo de productos (prendas, calzado y complementos) clasificados por temporada, color principal, colores secundarios y tallas acordes a su categoría. El sistema controlará el stock y la disponibilidad de cada producto por talla, así como los locales y los empleados asignados.
- **Proceso de compra y pagos:** Los clientes podrán realizar pedidos compuestos por líneas de pedido con cálculo automático del precio total, importe pendiente y estado del pedido y del pago, aplicando las reglas de negocio sobre deuda máxima, fraccionamiento de pagos y pago inicial mínimo antes del envío.
- **Gestión de devoluciones:** Habrá un módulo para solicitar devoluciones de pedidos siempre que hayan pasado menos de 30 días desde la compra.
- **Valoraciones, reseñas y ofertas:** Los clientes podrán valorar los pedidos recibidos y escribir reseñas sobre los comercios físicos con puntuaciones del 1 al 10. Además, el sistema permitirá gestionar ofertas temporales con porcentajes de descuento aplicados al precio de los productos.

## 2. Glosario de términos

Este glosario recoge los términos específicos del dominio de KUMAFU, ordenados alfabéticamente, necesarios para comprender la lógica del negocio y las entidades del modelo:

- **Baggy:** Tallaje de la prenda más holgada de lo normal.

![Ejemplo baggy](imagenes/baggy.jpg)

- **Cargo:** Tipo de pantalón con varios bolsillos. Tienen más volumen de tamaño.

![Ejemplo cargo](imagenes/cargo.png)

- **Cliente:** Usuario registrado que realiza pedidos y escribe reseñas sobre los comercios de KUMAFU. Dispone de una dirección de envío y de una deuda acumulada derivada.
- **Color:** Tonalidad asignada a un producto como color principal o como color secundario.
- **Denim:** Tono del color de un pantalón vaquero.

![Ejemplo denim](imagenes/denim.jpg)

- **Devolución:** Proceso iniciado por el cliente para devolver un pedido y cancelar la compra. La solicitud debe realizarse durante los 30 días posteriores a la compra.
- **Empleado:** Usuario contratado por KUMAFU que trabaja en un local y gestiona los pedidos de los clientes, con un límite máximo de 5 pedidos en camino simultáneamente.
- **Hoodie:** Término con el cual nos referimos a una sudadera con capucha.

![Ejemplo hoodie](imagenes/hoodie.jpg)

- **Joggers:** Tipo de pantalón largo ajustado en la zona de los tobillos.

![Ejemplo joggers](imagenes/joggers.jpg)

- **Línea de pedido:** Registro de detalle que vincula un pedido con un producto con talla concreta, indicando la cantidad solicitada y el precio unitario aplicado.
- **Local:** Establecimiento físico de KUMAFU ubicado en una ciudad, que puede ser de tipo comercio o almacén.
- **Oferta:** Promoción con fecha de inicio y fecha de fin opcional que aplica un porcentaje de descuento a un producto del catálogo.
- **Oversize:** Tallaje de una prenda más larga o grande de lo normal.

![Ejemplo oversize](imagenes/oversize.jpg)

- **Pago:** Transacción económica asociada a un pedido por una cantidad determinada. Los pedidos inferiores a 500 € solo admiten un único pago.
- **Pedido:** Registro que confirma la compra de un cliente. Agrupa los productos con talla seleccionados y calcula de forma derivada el precio total, el estado del pedido, el importe por pagar y el estado del pago.
- **Producto:** Artículo comercializado por KUMAFU (de categoría prenda, calzado o complemento), con temporada (primavera, verano, otoño, invierno o polivalente), precio, stock, color principal, colores secundarios, ofertas aplicables y tallas disponibles.

![Ejemplo camiseta logo](imagenes/camiseta%20logo.jpeg)

- **Reseña:** Opinión escrita por un cliente sobre un comercio físico de KUMAFU, compuesta por un asunto, un comentario y una valoración.
- **Talla:** Tamaño o medida aplicable a un producto, clasificada según su categoría de producto (prenda, calzado o complemento).
- **Valoración:** Puntuación numérica (del 1 al 10) asociada a un producto o que un cliente otorga a un pedido recibido o a un comercio en una reseña.


## 3. Visión general del sistema

### 3.1. Requisitos generales

#### OBJ-001: Gestionar las cuentas de usuario
- **Como:** Administrador.
- **Quiero:** Tener la capacidad para gestionar la información de la cuenta de todos los usuarios.
- **Para:** Conocer la información de clientes y empleados, y gestionar altas, modificaciones o eliminaciones de usuario.

#### OBJ-002: Gestionar su cuenta un usuario
- **Como:** Cliente.
- **Quiero:** Tener la capacidad para gestionar la información de mi propia cuenta.
- **Para:** Mantener actualizados mis datos personales y mi dirección de envío para futuros pedidos.

#### OBJ-003: Control de los pedidos
- **Como:** Encargado de almacén.
- **Quiero:** Saber de qué manera se está gestionando cada pedido y su estado de envío y pago.
- **Para:** Mantener una buena trazabilidad de cada pedido.

#### OBJ-004: Gestionar los productos
- **Como:** Gerente de la tienda.
- **Quiero:** Mantener actualizado el catálogo y el stock de los productos en cada una de sus tallas.
- **Para:** Que el cliente conozca la disponibilidad del producto y el stock restante del mismo.

#### OBJ-005: Gestionar las devoluciones
- **Como:** Gerente de la tienda.
- **Quiero:** Ofrecer un servicio seguro y eficaz de devoluciones dentro del plazo establecido.
- **Para:** Que el cliente disponga de facilidades si hay algún problema con el pedido recibido.

#### OBJ-006: Valoración de pedidos y comercios
- **Como:** Cliente.
- **Quiero:** Tener la capacidad para valorar la calidad de los pedidos recibidos.
- **Para:** Mostrar mi satisfacción o descontento con el servicio recibido y ayudar a mejorar el negocio.


### 3.2. Usuarios del sistema

- Administrador: Gestiona la configuración del sistema y tiene la totalidad de su control.

- **Jefe / Analista de Kumafu:** Consulta métricas de ventas, ingresos por comercio, productos y colores más populares, rendimiento de empleados y reseñas negativas para la toma de decisiones.

- **Gerente de la tienda:** Supervisa el día a día del catálogo, controla las ofertas, las devoluciones y que haya stock suficiente de los productos.

- **Encargado de almacén:** Controla el stock y la disponibilidad de los productos por talla y prepara los pedidos para su envío.

- **Cliente:** Consulta el catálogo, realiza pedidos, efectúa pagos, valora pedidos, escribe reseñas sobre comercios físicos y solicita devoluciones siempre que hayan pasado menos de 30 días.

## 4. Catálogo de requisitos

### 4.1. Requisitos funcionales

#### R.F.1. Deuda del cliente

- **Como:** administrador.
- **Quiero:** conocer cuánto dinero debe un cliente a la empresa entre todos sus pedidos enviados, pero no pagados completamente.
- **Para:** saber qué clientes son de mayor confianza.

#### R.F.2. Información del precio total

- **Como:** cliente.
- **Quiero:** saber el valor total de todas mis líneas de pedido.
- **Para:** controlar de forma más accesible la cantidad que se tiene que pagar.

#### R.F.3. Conocimiento sobre el estado del pedido

- **Como:** cliente.
- **Quiero:** poder consultar en qué proceso del envío se encuentra el pedido.
- **Para:** tener mejor localizado el envío.

#### R.F.4. Pagos pendientes de los pedidos

- **Como:** administrador.
- **Quiero:** localizar si el pedido tiene los pagos completos, además de indicar por cuanto el pago está incompleto en caso de estarlo.
- **Para:** poder gestionar la deuda del cliente a un nivel más detallado.

#### R.F.5. Ingresos por comercio del último año

- **Como:** analista de Kumafu.
- **Quiero:** poder ver todos los ingresos de pedidos pagados completamente realizados en el último año de cada uno de nuestros comercios, indicando su dirección, ciudad y comunidad Autónoma, ordenando de mayor a menor ingresos.
- **Para:** poder realizar estudios acerca del éxito de las tiendas físicas en las diferentes zonas.

#### R.F.6. Disponibilidad de los productos general

- **Como:** encargado del almacén.
- **Quiero:** conocer si queda cierto tipo de producto en cada una de sus tallas.
- **Para:** gestionar las caídas de existencias más ágilmente.

#### R.F.7. Inserción de productos en diferentes colores

- **Como:** administrador.
- **Quiero:** poder insertar un producto ya existente, pero indicando otro color primario (sustituyendo al color secundario si es preciso), teniendo las mismas características que su otro color, exceptuando el stock que debe estar a cero en todas sus tallas, y que al final del nombre del producto nuevo las 3 primeras letras del nuevo color primario.
- **Para:** agilizar la inserción de productos que solo difieren en color.

#### R.F.8. Encontrar producto más popular

- **Como:** jefe de Kumafu.
- **Quiero:** saber el producto más enviado en el último mes de cada categoría, indicando las unidades que se vendieron, el precio actual del producto y la fecha de la última oferta que tuvo el producto ese mes, si tuviera alguna.
- **Para:** controlar qué productos están gustando más entre los consumidores.

#### R.F.9. Color predominante del mes

- **Como:** jefe de Kumafu.
- **Quiero:** comprobar el color predominante en cantidad de unidades en los productos, en su respectivo mes y año.
- **Para:** saber los colores que gustan más en determinadas fechas y la evolución de los gustos del consumidor.

#### R.F.10. Borrado de pedidos incompletos

- **Como:** administrador.
- **Quiero:** borrar todas las líneas de pedido con su pedido correspondiente de todos los pedidos sin pagos cuya fecha de realización sea anterior a una determinada fecha.
- **Para:** eliminar datos que posiblemente sean de pedidos olvidados y que pueden llegar a ser confusos.

#### R.F.11. Valoración media de los empleados

- **Como:** administrador.
- **Quiero:** conocer la valoración media de los pedidos gestionados por un empleado.
- **Para:** estudiar el rendimiento de cada uno de mis empleados.


#### R.F.12. Empleados en Sevilla

- **Como:** administrador.
- **Quiero:** saber todos los empleados, con su nombre, sueldo y valoración media que trabajan actualmente en locales de la ciudad Sevilla.
- **Para:** conocer mejor a los empleados que están más cercanos a la central de la empresa.

#### R.F.13. Empleados del mes

- **Como:** jefe de Kumafu.
- **Quiero:** encontrar al empleado que haya gestionado más pedidos a lo largo del anterior mes completo en cada local, con los ingresos que ha aportado, desempatando con la valoración media actual del empleado.
- **Para:** poder felicitar e incluso recompensar los empleados de mayor rendimiento.

#### R.F.14. Reseñas negativas

- **Como:** jefe de Kumafu.
- **Quiero:** poder localizar todas las valoraciones con una nota inferior a cinco, tanto sobre los comercios como de los pedidos, indicando el usuario que hace la valoración y el comentario.
- **Para:** conocer los puntos débiles del negocio y poder mejorar en el futuro.

#### R.F.15. Agilización sobre el pago de deudas

- **Como:** cliente.
- **Quiero:** que exista una función que me permita pagar todas las deudas en un solo paso.
- **Para:** tener una interfaz más amistosa con la aplicación.

#### R.F.16. Promoción de temporada

- **Como:** administrador.
- **Quiero:** que dada una temporada, se pueda crear una oferta de hasta un 20% para cada producto que pertenezca a esa temporada, empezando el día que se crea la oferta terminando cuando el empleado indique.
- **Para:** poder ofertar más rápidamente las promociones estacionales.

#### R.F.17. Pedidos devueltos más recientes

- **Como:** administrador.
- **Quiero:** un listado de los pedidos con devolución, cuya fecha de solicitud sea de los anteriores 30 días, viendo el importe que se tendría que devolver, la descripción y ordenado por fecha de solicitud de la devolución de mayor a menor .
- **Para:** poder consultar de forma eficiente todos los pedidos cancelados por clientes.

#### R.F.18. Productos de lujo

- **Como:** encargado del almacén.
- **Quiero:** consultar todo producto con precio superior a 50 euros (40 euros si es blanco o negro su color primario) indicando además su categoría, color y ordenado de forma ascendente por precio.
- **Para:** tener un listado detallado de los productos de lujo de la empresa.

#### R.F.19. Empleados desocupados

- **Como:** administrador.
- **Quiero:** saber que empleados que trabajan en un almacén no están gestionando pedidos cuando mire la aplicación .
- **Para:** poder organizar el envío de pedidos de forma más ágil.

#### R.F.20. Subir sueldos

- **Como:** jefe de Kumafu.
- **Quiero:** que dado un porcentaje se incremente el sueldo de un empleado indicado siempre y cuando haya gestionado en los últimos 30 días pedidos con un importe total entre todos superior a 5000€.
- **Para:** que los empleados sientan que su esfuerzo por la empresa es valorado.


#### 4.1.1. Requisitos de información

##### R.I.01. Información sobre usuarios

Como administrador,
quiero disponer de la siguiente información sobre los usuarios:
- El nombre y los apellidos
- El correo electrónico
- La contraseña
- El teléfono

**Pruebas de aceptación**

- Se registra un usuario nuevo, se pide un listado de usuarios y aparece el usuario nuevo.
- Se modifican los datos de un usuario, se pide un listado de usuarios y aparece el usuario con los datos modificados.
- Se elimina un usuario, se pide un listado de usuarios y aparece como eliminado.
- Se intenta registrar un usuario con un correo electrónico ya registrado y se recibe un mensaje de error.
- No se permiten registros de usuarios nuevos ni modificaciones que dejen sin valor algún dato obligatorio.

##### R.I.02. Información sobre clientes

Como administrador,
quiero disponer de la siguiente información sobre los clientes:
- Sus datos de usuario (nombre, apellidos, correo electrónico, contraseña y teléfono)
- La dirección de envío
- La deuda acumulada
- Los pedidos que realiza el cliente
- Las reseñas que escribe el cliente

**Pruebas de aceptación**

- Se registra un cliente nuevo, se pide un listado de clientes y aparece el cliente nuevo con su dirección de envío y su deuda calculada.
- Se modifican los datos de un cliente, se pide un listado de clientes y aparece el cliente con los datos modificados.
- Se elimina un cliente, se pide un listado de clientes y aparece como eliminado.
- No se permiten registros de clientes nuevos ni modificaciones que dejen sin valor la dirección de envío o sus datos de usuario.
- Se intenta registrar un usuario como cliente cuando ya está registrado como empleado y se recibe un mensaje de error.

##### R.I.03. Información sobre empleados

Como administrador,
quiero disponer de la siguiente información sobre los empleados:
- Sus datos de usuario (nombre, apellidos, correo electrónico, contraseña y teléfono)
- La fecha de incorporación
- El salario
- La valoración media
- Los pedidos que gestiona el empleado
- El local en el que trabaja

**Pruebas de aceptación**

- Se registra un empleado nuevo, se pide un listado de empleados y aparece el empleado nuevo con su fecha de incorporación, salario, local asignado y valoración media.
- Se modifican los datos de un empleado, se pide un listado de empleados y aparece el empleado con los datos modificados.
- Se elimina un empleado, se pide un listado de empleados y aparece como eliminado.
- No se permiten registros de empleados nuevos ni modificaciones que dejen sin valor la fecha de incorporación, el salario, el local en el que trabaja o sus datos de usuario.
- Se intenta registrar un usuario como empleado cuando ya está registrado como cliente y se recibe un mensaje de error.

##### R.I.04. Información sobre pedidos

Como encargado de almacén,
quiero disponer de la siguiente información sobre los pedidos:
- El cliente que realiza el pedido, si consta
- El empleado que gestiona el pedido, si tiene uno asignado
- La fecha en la que se realizó el pedido
- La fecha de envío, si se ha producido
- La fecha de entrega, si se ha producido
- La valoración y el comentario del cliente, si se han registrado
- El precio total del pedido
- El estado del pedido (procesando pedido, en camino, entregado o cancelado)
- El importe pendiente por pagar y el estado del pago (pendiente o completo)
- Los productos con talla incluidos en el pedido a través de sus líneas de pedido
- Los pagos realizados sobre el pedido
- La devolución asociada, si se ha solicitado

**Pruebas de aceptación**

- Se registra un pedido nuevo asociado a un cliente, se pide un listado de pedidos y aparece el pedido nuevo.
- Se modifican los datos de un pedido (como su fecha de envío, fecha de entrega, valoración, comentario o empleado asignado), se pide un listado de pedidos y aparece con los datos modificados.
- Se elimina un pedido, se pide un listado de pedidos y aparece como eliminado.
- No se permiten registros de pedidos nuevos ni modificaciones que dejen sin valor la fecha de realización; en cambio, se permite dejar vacías la fecha de envío, la fecha de entrega, la valoración, el comentario, el empleado asignado y el cliente si este deja de constar.

##### R.I.05. Información sobre líneas de pedido

Como encargado de almacén,
quiero disponer de la siguiente información sobre las líneas de pedido:
- El pedido al que pertenece la línea
- El producto con talla incluido en la línea
- La cantidad solicitada del producto con talla
- El precio unitario aplicado al producto en el pedido

**Pruebas de aceptación**

- Se registra una línea de pedido nueva asociando un pedido y un producto con talla, se consulta el detalle del pedido y aparece la línea nueva.
- Se modifica la cantidad de una línea de pedido, se consulta el detalle del pedido y aparece con la cantidad modificada.
- Se elimina una línea de pedido, se consulta el detalle del pedido y deja de aparecer.
- No se permiten registros ni modificaciones de líneas de pedido que dejen sin valor el pedido, el producto con talla, la cantidad o el precio unitario.

##### R.I.06. Información sobre pagos

Como cliente,
quiero disponer de la siguiente información sobre los pagos:
- El pedido al que corresponde el pago
- La cantidad abonada

**Pruebas de aceptación**

- Se registra un pago nuevo asociado a un pedido, se pide un listado de pagos del pedido y aparece el pago nuevo.
- Se modifica la cantidad de un pago, se pide un listado de pagos y aparece el pago con la cantidad modificada.
- Se elimina un pago, se pide un listado de pagos y aparece como eliminado.
- No se permiten registros de pagos nuevos ni modificaciones que dejen sin valor la cantidad o el pedido asociado.

##### R.I.07. Información sobre productos

Como gerente de la tienda,
quiero disponer de la siguiente información sobre los productos:
- El nombre del producto
- La descripción, si se proporciona
- La valoración, si dispone de ella
- El precio del producto
- La temporada (primavera, verano, otoño, invierno o polivalente)
- La categoría del producto (prenda, calzado o complemento)
- El stock total disponible del producto
- El color principal y los colores secundarios del producto
- Las tallas que posee el producto, y para cada combinación de producto con talla:
  - Su nombre
  - Su stock disponible
  - Su disponibilidad
  - Los pedidos en los que se solicita a través de sus líneas de pedido
- Las ofertas aplicadas al producto

**Pruebas de aceptación**

- Se registra un producto nuevo indicando su nombre, precio, temporada, categoría y color principal, se pide un listado de productos y aparece el producto nuevo con su stock total.
- Se modifican los datos de un producto, se pide un listado de productos y aparece el producto con los datos modificados.
- Se elimina un producto, se pide un listado de productos y aparece como eliminado.
- No se permiten registros de productos nuevos ni modificaciones que dejen sin valor el nombre, el precio, la temporada, la categoría o el color principal; sí se permite dejar vacías la descripción y la valoración.

##### R.I.08. Información sobre devoluciones

Como gerente de la tienda,
quiero disponer de la siguiente información sobre las devoluciones:
- El pedido sobre el que se solicita la devolución
- La fecha en la que se realizó la solicitud
- La descripción del motivo de la devolución, si se proporciona

**Pruebas de aceptación**

- Se registra una devolución nueva asociada a un pedido, se pide un listado de devoluciones y aparece la devolución nueva.
- Se modifica la descripción de una devolución, se pide un listado de devoluciones y aparece con la descripción modificada.
- Se elimina una devolución, se pide un listado de devoluciones y aparece como eliminada.
- Se intenta registrar una segunda devolución para un mismo pedido o dejar sin valor la fecha de solicitud o el pedido asociado y se recibe un mensaje de error.

##### R.I.09. Información sobre ofertas

Como gerente de la tienda,
quiero disponer de la siguiente información sobre las ofertas:
- El producto al que se aplica la oferta
- El porcentaje de descuento
- La fecha de inicio de la oferta
- La fecha de finalización de la oferta, si tiene una definida

**Pruebas de aceptación**

- Se registra una oferta nueva asociada a un producto, se pide un listado de ofertas y aparece la oferta nueva.
- Se modifican los datos de una oferta, se pide un listado de ofertas y aparece con los datos modificados.
- Se elimina una oferta, se pide un listado de ofertas y aparece como eliminada.
- No se permiten registros de ofertas nuevas ni modificaciones que dejen sin valor el producto, el porcentaje de descuento o la fecha de inicio, ni cuya fecha de finalización sea anterior o igual a la fecha de inicio; sí se permite dejar vacía la fecha de finalización.

##### R.I.10. Información sobre colores

Como gerente de la tienda,
quiero disponer de la siguiente información sobre los colores:
- El nombre del color
- Los productos que tienen dicho color como color principal
- Los productos que tienen dicho color como color secundario

**Pruebas de aceptación**

- Se registra un color nuevo, se pide un listado de colores y aparece el color nuevo.
- Se modifica el nombre de un color, se pide un listado de colores y aparece con el nombre modificado.
- Se elimina un color sin productos asociados, se pide un listado de colores y aparece como eliminado.
- No se permiten registros de colores nuevos ni modificaciones que dejen sin valor el nombre.

##### R.I.11. Información sobre tallas

Como gerente de la tienda,
quiero disponer de la siguiente información sobre las tallas:
- El nombre de la talla
- La categoría de producto a la que corresponde la talla (prenda, calzado o complemento)
- Los productos que poseen dicha talla

**Pruebas de aceptación**

- Se registra una talla nueva indicando su nombre y su categoría de producto, se pide un listado de tallas y aparece la talla nueva.
- Se modifican los datos de una talla, se pide un listado de tallas y aparece con los datos modificados.
- Se elimina una talla sin productos asociados, se pide un listado de tallas y aparece como eliminada.
- Se intenta registrar una talla con un nombre ya registrado o dejando sin valor el nombre o la categoría de producto y se recibe un mensaje de error.

##### R.I.12. Información sobre locales

Como administrador,
quiero disponer de la siguiente información sobre los locales:
- La calle en la que se encuentra el local
- La ciudad a la que pertenece el local, si se indica
- El tipo de local (almacén o comercio)
- Los empleados que trabajan en el local
- Las reseñas realizadas sobre el local

**Pruebas de aceptación**

- Se registra un local nuevo, se pide un listado de locales y aparece el local nuevo.
- Se modifican los datos de un local, se pide un listado de locales y aparece con los datos modificados.
- Se elimina un local, se pide un listado de locales y aparece como eliminado.
- No se permiten registros de locales nuevos ni modificaciones que dejen sin valor la calle o el tipo de local; sí se permite dejar sin indicar la ciudad.

##### R.I.13. Información sobre reseñas

Como cliente,
quiero disponer de la siguiente información sobre las reseñas:
- El cliente que escribe la reseña, si consta
- El local al que aplica la reseña
- El asunto de la reseña
- El comentario de la reseña
- La valoración otorgada

**Pruebas de aceptación**

- Se registra una reseña nueva sobre un comercio, se pide un listado de reseñas y aparece la reseña nueva.
- Se modifican los datos de una reseña, se pide un listado de reseñas y aparece con los datos modificados.
- Se elimina una reseña, se pide un listado de reseñas y aparece como eliminada.
- No se permiten registros de reseñas nuevas ni modificaciones que dejen sin valor el local, el asunto, el comentario o la valoración, ni con una valoración fuera del rango permitido.

##### R.I.14. Información sobre ciudades

Como administrador,
quiero disponer de la siguiente información sobre las ciudades:
- El nombre de la ciudad
- La comunidad autónoma a la que pertenece, si se indica
- Los locales ubicados en la ciudad

**Pruebas de aceptación**

- Se registra una ciudad nueva, se pide un listado de ciudades y aparece la ciudad nueva.
- Se modifican los datos de una ciudad, se pide un listado de ciudades y aparece con los datos modificados.
- Se elimina una ciudad, se pide un listado de ciudades y aparece como eliminada.
- No se permiten registros de ciudades nuevas ni modificaciones que dejen sin valor el nombre; sí se permite dejar sin indicar la comunidad autónoma.

##### R.I.15. Información sobre comunidades autónomas

Como administrador,
quiero disponer de la siguiente información sobre las comunidades autónomas:
- El nombre de la comunidad autónoma
- Las ciudades que pertenecen a dicha comunidad autónoma

**Pruebas de aceptación**

- Se registra una comunidad autónoma nueva, se pide un listado de comunidades autónomas y aparece la comunidad autónoma nueva.
- Se modifica el nombre de una comunidad autónoma, se pide un listado de comunidades autónomas y aparece con el nombre modificado.
- Se elimina una comunidad autónoma, se pide un listado de comunidades autónomas y aparece como eliminada.
- Se intenta registrar una comunidad autónoma con un nombre ya registrado o dejando sin valor el nombre y se recibe un mensaje de error.


#### 4.1.2. Reglas de negocio

##### R.N.001. Evitar compras de alta deuda con clientes

Como jefe de Kumafu,
quiero que un cliente con una deuda mayor o igual a 4000 euros no pueda solicitar más pedidos, para evitar pérdidas financieras elevadas en caso de que un cliente tarde en pagar sus deudas.

##### R.N.002. Limitación de gestiones de pedido

Como jefe de recursos humanos,
quiero que los empleados no puedan gestionar más de 5 pedidos con estado `EN_CAMINO`, para evitar sobrecarga de trabajo y garantizar la gestión de cada pedido de la forma más centrada posible.

##### R.N.003. Tiempo de devolución

Como director de marketing,
quiero que solo se pueda devolver un pedido si han pasado menos de 30 días, para no dar un margen de prueba de los productos Kumafu demasiado alto.

##### R.N.004. Limitaciones de pagos múltiples

Como jefe de Kumafu,
quiero prohibir que los pedidos de importe total inferior a 500 euros se hagan con más de un pago, para reducir el número de deudas a la venta al pormenor.

##### R.N.005. Pago inicial en pedidos

Como jefe de Kumafu,
quiero que no se pueda asignar una fecha de envío a un pedido hasta que se haya pagado al menos un 40% del valor de este, para afianzar la compra con el cliente.

##### R.N.006. Cálculo del precio unitario con descuento

Como gerente de la tienda,
quiero que el precio unitario de cada línea de pedido se calcule multiplicando el precio del producto por el porcentaje de descuento de su oferta activa, para aplicar automáticamente las promociones vigentes.

##### R.N.007. Correspondencia entre categoría de producto y categoría de talla

Como gerente de la tienda,
quiero que los productos solo se puedan asociar con tallas cuyas categorías sean idénticas, para evitar incoherencias en el tallaje del catálogo.

##### R.N.008. Prohibición de reseñas en almacenes

Como administrador,
quiero que las reseñas no puedan realizarse nunca a un local de tipo almacén, para que los clientes valoren únicamente los comercios abiertos al público.

##### R.N.009. Distinción entre color principal y color secundario

Como gerente de la tienda,
quiero que el color secundario de un producto no pueda ser igual al color principal del mismo producto, para evitar información redundante en el catálogo.

### 4.2. Mapa de historias de usuario (opcional)

### 4.3. Requisitos no funcionales (opcional)

#### R.N.F.01. Tiempo de respuesta en consultas del catálogo

- **Como:** Cliente.
- **Quiero:** Que las consultas y el filtrado de productos por nombre, precio o disponibilidad respondan en menos de 2 segundos.
- **Para:** Navegar por el catálogo de forma fluida sin tiempos de espera que dificulten la compra.

#### R.N.F.02. Protección de credenciales y datos de acceso

- **Como:** Administrador.
- **Quiero:** Que las contraseñas de los usuarios (`contraseña`) se almacenen de forma cifrada y que nunca se expongan en texto plano en las consultas del sistema.
- **Para:** Garantizar la privacidad y la seguridad de las cuentas de los clientes y empleados.

#### R.N.F.03. Integridad transaccional en pedidos y pagos

- **Como:** Gerente de la tienda.
- **Quiero:** Que el registro de pedidos, sus líneas de detalle, los pagos y las actualizaciones de stock se ejecuten de forma atómica (propiedades ACID).
- **Para:** Evitar inconsistencias en el inventario o en el cálculo de la deuda del cliente ante posibles fallos del sistema durante una compra.

#### R.N.F.04. Compatibilidad con el gestor de base de datos

- **Como:** Administrador.
- **Quiero:** Que la persistencia de datos, restricciones declarativas, procedimientos y disparadores funcionen íntegramente sobre un servidor de bases de datos MariaDB.
- **Para:** Asegurar la portabilidad, el despliegue estandarizado y el cumplimiento de la normativa técnica del sistema.

#### R.N.F.05. Usabilidad y diseño adaptable de la interfaz web

- **Como:** Cliente.
- **Quiero:** Que la interfaz web de la tienda sea intuitiva y se adapte correctamente tanto a ordenadores como a dispositivos móviles.
- **Para:** Poder consultar el catálogo, realizar pedidos y gestionar devoluciones cómodamente desde cualquier dispositivo.

---

## 5. Modelo conceptual

### 5.1. Diagramas de clases UML

![Diagrama de clases UML del sistema KUMAFU](imagenes/kumafu_UML_9.svg)

### 5.2. Escenarios de prueba

A continuación se presentan los escenarios de prueba correspondientes a cada regla de negocio (`RN-001` a `RN-009`), validando el comportamiento del modelo conceptual mediante descripciones textuales.

---

#### Escenarios de prueba de la RN-001

**Casos positivos**

- Un cliente sin deudas con la empresa solicita un nuevo pedido.
- Un cliente con una deuda calculada de 3999,99 euros hacia la empresa solicita un nuevo pedido.

**Casos negativos**

- Salta una excepción esperada cuando un cliente con una deuda de 4000 euros (o superior, por ejemplo 4980 euros) intenta solicitar un nuevo pedido.

#### Escenarios de prueba de la RN-002

**Casos positivos**

- Un empleado de la empresa está a cargo de 3 pedidos con estado `EN_CAMINO` y se le asigna otro pedido más en camino.
- Un empleado de la empresa no tiene ningún pedido en camino asociado y se le asignan 4 pedidos con estado `EN_CAMINO`.

**Casos negativos**

- Salta una excepción esperada cuando un empleado está a cargo de 5 pedidos con estado `EN_CAMINO` y llega una petición para encargarse de 1 pedido más en camino.

#### Escenarios de prueba de la RN-003

**Casos positivos**

- Un cliente solicita la devolución de un pedido a la semana de realizarlo.
- Un cliente solicita la devolución de un pedido a los 29 días de realizarlo.

**Casos negativos**

- Salta una excepción esperada cuando un cliente intenta solicitar la devolución de un pedido dos meses después de realizarlo.

#### Escenarios de prueba de la RN-004

**Casos positivos**

- Un cliente trata de hacer un pago menor a 500.00 euros en un solo plazo.
- Un cliente trata de hacer un pago de 2499.99 euros en 3 plazos distintos de 833.33 euros cada uno.

**Casos negativos**

- Salta una excepción esperada cuando un cliente trata de hacer un pago de 200.00 euros en más de un plazo.

#### Escenarios de prueba de la RN-005

**Casos positivos**

- Un empleado envía un pedido de 80.00 euros después que el cliente pague la cantidad íntegra del mismo.
- Un empleado envía un pedido de 600.00 euros después que el cliente pague 240.00 euros del mismo.

**Casos negativos**

- Salta una excepción esperada si un empleado envía un pedido de 160.00 euros después de que el cliente pague solo 20.00 euros del mismo.

#### Escenarios de prueba de la RN-006

**Casos positivos**

- Se inserta una línea de pedido para un producto con precio base de 50.00 euros que tiene una oferta activa del 20% de descuento, y el `precioUnitario` registrado en la línea es de 40.00 euros.
- Se inserta una línea de pedido para un producto con precio base de 30.00 euros sin ofertas activas en esa fecha, y el `precioUnitario` registrado en la línea es de 30.00 euros.

**Casos negativos**

- Salta un error o inconsistencia si al aplicar una oferta activa del 20% sobre un producto de 50.00 euros el precio unitario de la línea no refleja el descuento correspondiente.

#### Escenarios de prueba de la RN-007

**Casos positivos**

- Se asocia un producto de categoría `CALZADO` con una talla de categoría `CALZADO` (por ejemplo, talla `42`).
- Se asocia un producto de categoría `PRENDA` con una talla de categoría `PRENDA` (por ejemplo, talla `M`).
- Se asocia un producto de categoría `COMPLEMENTO` con una talla de categoría `COMPLEMENTO` (por ejemplo, talla `ÚNICA`).

**Casos negativos**

- Salta una excepción esperada cuando se intenta asociar un producto de categoría `PRENDA` con una talla de categoría `CALZADO`.
- Salta una excepción esperada cuando se intenta asociar un producto de categoría `CALZADO` con una talla de categoría `COMPLEMENTO`.

#### Escenarios de prueba de la RN-008

**Casos positivos**

- Un cliente registra una reseña sobre un local cuyo tipo es `COMERCIO`.

**Casos negativos**

- Salta una excepción esperada cuando un cliente intenta registrar una reseña dirigida a un local cuyo tipo es `ALMACÉN`.

#### Escenarios de prueba de la RN-009

**Casos positivos**

- A un producto cuyo color principal es `Blanco` se le añade como color secundario `Negro`.

**Casos negativos**

- Salta una excepción esperada cuando a un producto cuyo color principal es `Blanco` se intenta añadir como color secundario el mismo color `Blanco`.

---

## 6. Matrices de trazabilidad

Matriz de trazabilidad entre los objetivos generales y los requisitos de información y reglas de negocio:

|            | OBJ-001 | OBJ-002 | OBJ-003 | OBJ-004 | OBJ-005 | OBJ-006 |
| :--------- | :-----: | :-----: | :-----: | :-----: | :-----: | :-----: |
| **RI-01**  |    X    |    X    |         |         |         |         |
| **RI-02**  |    X    |    X    |    X    |         |         |    X    |
| **RI-03**  |    X    |         |    X    |         |         |         |
| **RI-04**  |         |    X    |    X    |         |    X    |    X    |
| **RI-05**  |         |         |    X    |    X    |         |         |
| **RI-06**  |         |    X    |    X    |         |         |         |
| **RI-07**  |         |         |         |    X    |         |    X    |
| **RI-08**  |         |    X    |    X    |         |    X    |         |
| **RI-09**  |         |         |         |    X    |         |         |
| **RI-10**  |         |         |         |    X    |         |         |
| **RI-11**  |         |         |         |    X    |         |         |
| **RI-12**  |    X    |         |    X    |         |         |    X    |
| **RI-13**  |         |    X    |         |         |         |    X    |
| **RI-14**  |    X    |         |    X    |         |         |         |
| **RI-15**  |    X    |         |    X    |         |         |         |
| **RN-001** |         |    X    |    X    |         |         |         |
| **RN-002** |         |         |    X    |         |         |         |
| **RN-003** |         |         |         |         |    X    |         |
| **RN-004** |         |         |    X    |         |         |         |
| **RN-005** |         |         |    X    |         |         |         |
| **RN-006** |         |         |    X    |    X    |         |         |
| **RN-007** |         |         |         |    X    |         |         |
| **RN-008** |         |         |         |         |         |    X    |
| **RN-009** |         |         |         |    X    |         |         |

Matriz de trazabilidad entre los requisitos funcionales y los requisitos de información y reglas de negocio:

|           | RI-01 | RI-02 | RI-03 | RI-04 | RI-05 | RI-06 | RI-07 | RI-08 | RI-09 | RI-10 | RI-11 | RI-12 | RI-13 | RI-14 | RI-15 | RN-001 | RN-002 | RN-003 | RN-004 | RN-005 | RN-006 | RN-007 | RN-008 | RN-009 |
| :-------- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :----: | :----: | :----: | :----: | :----: | :----: | :----: | :----: | :----: |
| **RF-1**  |       |   X   |       |   X   |   X   |   X   |       |       |       |       |       |       |       |       |       |   X    |        |        |        |        |        |        |        |        |
| **RF-2**  |       |       |       |   X   |   X   |       |       |       |       |       |       |       |       |       |       |        |        |        |        |        |   X    |        |        |        |
| **RF-3**  |       |       |       |   X   |       |       |       |   X   |       |       |       |       |       |       |       |        |   X    |        |        |   X    |        |        |        |        |
| **RF-4**  |       |       |       |   X   |   X   |   X   |       |       |       |       |       |       |       |       |       |        |        |        |   X    |   X    |        |        |        |        |
| **RF-5**  |       |       |   X   |   X   |   X   |   X   |       |       |       |       |       |   X   |       |   X   |   X   |        |        |        |        |        |        |        |        |        |
| **RF-6**  |       |       |       |       |       |       |   X   |       |       |       |   X   |       |       |       |       |        |        |        |        |        |        |        |        |        |
| **RF-7**  |       |       |       |       |       |       |   X   |       |       |   X   |   X   |       |       |       |       |        |        |        |        |        |        |        |        |   X    |
| **RF-8**  |       |       |       |   X   |   X   |       |   X   |       |   X   |       |       |       |       |       |       |        |        |        |        |        |        |        |        |        |
| **RF-9**  |       |       |       |   X   |   X   |       |   X   |       |       |   X   |       |       |       |       |       |        |        |        |        |        |        |        |        |   X    |
| **RF-10** |       |       |       |   X   |   X   |       |       |       |       |       |       |       |       |       |       |        |        |        |        |        |        |        |        |        |
| **RF-11** |   X   |       |   X   |   X   |       |       |       |       |       |       |       |       |       |       |       |        |        |        |        |        |        |        |        |        |
| **RF-12** |   X   |       |   X   |   X   |       |       |       |       |       |       |       |   X   |       |   X   |       |        |        |        |        |        |        |        |        |        |
| **RF-13** |   X   |       |   X   |   X   |   X   |       |       |       |       |       |       |   X   |       |       |       |        |        |        |        |        |        |        |        |        |
| **RF-14** |   X   |   X   |       |   X   |       |       |       |       |       |       |       |   X   |   X   |       |       |        |        |        |        |        |        |        |   X    |        |
| **RF-15** |       |   X   |       |   X   |   X   |   X   |       |       |       |       |       |       |       |       |       |   X    |        |        |   X    |        |        |        |        |        |
| **RF-16** |       |       |       |       |       |       |   X   |       |   X   |       |       |       |       |       |       |        |        |        |        |        |   X    |        |        |        |
| **RF-17** |       |       |       |   X   |       |   X   |       |   X   |       |       |       |       |       |       |       |        |        |   X    |        |        |        |        |        |        |
| **RF-18** |       |       |       |       |       |       |   X   |       |       |   X   |       |       |       |       |       |        |        |        |        |        |        |        |        |        |
| **RF-19** |   X   |       |   X   |   X   |       |       |       |       |       |       |       |   X   |       |       |       |        |   X    |        |        |        |        |        |        |        |
| **RF-20** |   X   |       |   X   |   X   |   X   |       |       |       |       |       |       |       |       |       |       |        |        |        |        |        |        |        |        |        |

Matriz de trazabilidad entre los elementos del modelo conceptual y los requisitos de información y reglas de negocio:

|            | Usuario | Cliente | Empleado | Pedido | LíneaPedido | Pago  | Producto | ProductoconTalla | Talla | Color | ColorSecundario | Oferta | Devolucion | Local | Reseña | Ciudad | ComunidadAutonoma | Restr. RN-001..009 |
| :--------- | :-----: | :-----: | :------: | :----: | :---------: | :---: | :------: | :--------------: | :---: | :---: | :-------------: | :----: | :--------: | :---: | :----: | :----: | :---------------: | :----------------: |
| **RI-01**  |    X    |    X    |    X     |        |             |       |          |                  |       |       |                 |        |            |       |        |        |                   |                    |
| **RI-02**  |    X    |    X    |          |   X    |             |       |          |                  |       |       |                 |        |            |       |   X    |        |                   |       RN-001       |
| **RI-03**  |    X    |         |    X     |   X    |             |       |          |                  |       |       |                 |        |            |   X   |        |        |                   |       RN-002       |
| **RI-04**  |         |    X    |    X     |   X    |      X      |   X   |          |        X         |       |       |                 |        |     X      |       |        |        |                   | RN-001..RN-005     |
| **RI-05**  |         |         |          |   X    |      X      |       |          |        X         |       |       |                 |        |            |       |        |        |                   |       RN-006       |
| **RI-06**  |         |         |          |   X    |             |   X   |          |                  |       |       |                 |        |            |       |        |        |                   |   RN-004, RN-005   |
| **RI-07**  |         |         |          |        |             |       |    X     |        X         |   X   |   X   |        X        |   X    |            |       |        |        |                   |   RN-007, RN-009   |
| **RI-08**  |         |         |          |   X    |             |       |          |                  |       |       |                 |        |     X      |       |        |        |                   |       RN-003       |
| **RI-09**  |         |         |          |        |             |       |    X     |                  |       |       |                 |   X    |            |       |        |        |                   |       RN-006       |
| **RI-10**  |         |         |          |        |             |       |    X     |                  |       |   X   |        X        |        |            |       |        |        |                   |       RN-009       |
| **RI-11**  |         |         |          |        |             |       |    X     |        X         |   X   |       |                 |        |            |       |        |        |                   |       RN-007       |
| **RI-12**  |         |         |    X     |        |             |       |          |                  |       |       |                 |        |            |   X   |   X    |   X    |                   |       RN-008       |
| **RI-13**  |         |    X    |          |        |             |       |          |                  |       |       |                 |        |            |   X   |   X    |        |                   |       RN-008       |
| **RI-14**  |         |         |          |        |             |       |          |                  |       |       |                 |        |            |   X   |        |   X    |         X         |                    |
| **RI-15**  |         |         |          |        |             |       |          |                  |       |       |                 |        |            |       |        |   X    |         X         |                    |
| **RN-001** |         |    X    |          |   X    |      X      |   X   |          |                  |       |       |                 |        |            |       |        |        |                   |       RN-001       |
| **RN-002** |         |         |    X     |   X    |             |       |          |                  |       |       |                 |        |            |       |        |        |                   |       RN-002       |
| **RN-003** |         |         |          |   X    |             |       |          |                  |       |       |                 |        |     X      |       |        |        |                   |       RN-003       |
| **RN-004** |         |         |          |   X    |             |   X   |          |                  |       |       |                 |        |            |       |        |        |                   |       RN-004       |
| **RN-005** |         |         |          |   X    |             |   X   |          |                  |       |       |                 |        |            |       |        |        |                   |       RN-005       |
| **RN-006** |         |         |          |        |      X      |       |    X     |        X         |       |       |                 |   X    |            |       |        |        |                   |       RN-006       |
| **RN-007** |         |         |          |        |             |       |    X     |        X         |   X   |       |                 |        |            |       |        |        |                   |       RN-007       |
| **RN-008** |         |         |          |        |             |       |          |                  |       |       |                 |        |            |   X   |   X    |        |                   |       RN-008       |
| **RN-009** |         |         |          |        |             |       |    X     |                  |       |   X   |        X        |        |            |       |        |        |                   |       RN-009       |

---

## 7. Modelo relacional en 3FN

A continuación se muestran las relaciones en Tercera Forma Normal (3FN) obtenidas al transformar el modelo conceptual (`imagenes/kumafu_UML_9.svg`), usando la notación `!` (clave primaria), `#` (clave candidata / única) y `@` (clave ajena):

- **Usuarios**(`!id`, `#email`, `contraseña`, `nombre`, `apellidos`, `telefono`)
- **Clientes**(`!id`, `#@usuarioId`, `direccionEnvio`)
- **ComunidadesAutonomas**(`!id`, `#nombre`)
- **Ciudades**(`!id`, `@comunidadAutonomaId`, `nombre`)
- **Locales**(`!id`, `@ciudadId`, `calle`, `tipo`)
- **Empleados**(`!id`, `#@usuarioId`, `@localId`, `fechaIncorporacion`, `salario`)
- **Resenas**(`!id`, `@clienteId`, `@localId`, `asunto`, `comentario`, `valoracion`)
- **Colores**(`!id`, `#nombre`)
- **Productos**(`!id`, `@colorPrincipalId`, `nombre`, `descripcion`, `precio`, `temporada`, `categoria`, `valoracion`)
- **ColoresSecundarios**(`!id`, `#(@productoId, @colorId)`)
- **Tallas**(`!id`, `#nombre`, `categoria`)
- **ProductosConTalla**(`!id`, `#(@productoId, @tallaId)`, `nombre`, `stock`)
- **Ofertas**(`!id`, `@productoId`, `porcentajeDescuento`, `fechaInicio`, `fechaFin`)
- **Pedidos**(`!id`, `@clienteId`, `@empleadoId`, `fechaRealizacion`, `fechaEnvio`, `fechaEntrega`, `valoracion`, `comentario`)
- **LineasPedido**(`!id`, `#(@pedidoId, @productoConTallaId)`, `precioUnitario`, `cantidadProducto`)
- **Pagos**(`!id`, `@pedidoId`, `cantidad`)
- **Devoluciones**(`!id`, `#@pedidoId`, `fechaSolicitud`, `descripcion`)

### 7.1. Justificación de la estrategia de transformación de jerarquías

En el modelo conceptual definitivo (`imagenes/kumafu_UML_9.svg`) se identifica una jerarquía de generalización/especialización sobre la superclase **Usuario**, especializada en las subclases **Cliente** y **Empleado** bajo la restricción **`{completa, disjunta}`**.

Para su paso al modelo relacional en 3FN se ha elegido la **estrategia de creación de una relación para la superclase y una relación independiente para cada subclase** (**Usuarios**, **Clientes** y **Empleados**), por los siguientes motivos:

1. **Evita valores nulos (`NULL`) sistemáticos:** A diferencia de la estrategia de una única tabla para toda la jerarquía, esta solución evita almacenar columnas vacías para cada subtipo (como `direccionEnvio` en todos los empleados, o `fechaIncorporacion`, `salario` y `@localId` en todos los clientes), permitiendo declarar dichos atributos como `NOT NULL` en su tabla correspondiente.
2. **Centraliza credenciales y garantiza la unicidad global de `#email`:** Frente a la estrategia de crear únicamente tablas para las subclases (eliminando **Usuarios**), conservar la tabla **Usuarios** centraliza los datos comunes de acceso y contacto (`#email`, `contraseña`, `nombre`, `apellidos`, `telefono`) y asegura de forma declarativa mediante `UNIQUE (email)` que no puedan existir un cliente y un empleado con el mismo correo electrónico.
3. **Mantiene la integridad referencial de las asociaciones específicas:** Al existir las tablas **Clientes** y **Empleados** con clave ajena única (`#@usuarioId`), las relaciones específicas **solicita** (`Clientes` — `Pedidos`), **escribe** (`Clientes` — `Resenas`), **gestiona** (`Empleados` — `Pedidos`) y **trabaja** (`Empleados` — `Locales`) se implementan directamente con claves ajenas tipadas. La disyunción (`disjunta`) se garantiza mediante disparadores (*triggers*) en SQL que impiden registrar un mismo `usuarioId` simultáneamente en **Clientes** y **Empleados**.

*(Nota: En la evolución hacia el diagrama definitivo `kumafu_UML_9.svg`, la antigua jerarquía de **Producto** se simplificó sustituyéndola por los atributos `categoria` (`TipoProducto`) y `temporada` (`Temporada`) junto con la relación `posee` hacia `Talla`, evitando tablas adicionales con un único atributo específico y simplificando las consultas del catálogo).*

## 8. Matriz de trazabilidad entre el modelo conceptual y SQL (opcional)

La matriz relaciona las restricciones del modelo conceptual (`RN-001` a `RN-009` y restricciones de dominio) con los elementos del modelo tecnológico en SQL (tablas, restricciones declarativas y disparadores):

| Elemento SQL / Restricción             | RN-001 | RN-002 | RN-003 | RN-004 | RN-005 | RN-006 | RN-007 | RN-008 | RN-009 |
| :------------------------------------- | :----: | :----: | :----: | :----: | :----: | :----: | :----: | :----: | :----: |
| **Tabla `Clientes`**                   |   X    |        |        |        |        |        |        |        |        |
| **Tabla `Empleados`**                  |        |   X    |        |        |        |        |        |        |        |
| **Tabla `Locales`**                    |        |        |        |        |        |        |        |   X    |        |
| **Tabla `Resenas`**                    |        |        |        |        |        |        |        |   X    |        |
| **Tabla `Productos`**                  |        |        |        |        |        |   X    |   X    |        |   X    |
| **Tabla `ColoresSecundarios`**         |        |        |        |        |        |        |        |        |   X    |
| **Tabla `Tallas` / `ProductosConTalla`** |        |        |        |        |        |   X    |   X    |        |        |
| **Tabla `Ofertas`**                    |        |        |        |        |        |   X    |        |        |        |
| **Tabla `Pedidos`**                    |   X    |   X    |   X    |   X    |   X    |        |        |        |        |
| **Tabla `LineasPedido`**               |   X    |        |        |   X    |   X    |   X    |        |        |        |
| **Tabla `Pagos`**                      |   X    |        |        |   X    |   X    |        |        |        |        |
| **Tabla `Devoluciones`**               |        |        |   X    |        |        |        |        |        |        |
| **CHECK `chk_fechas_pedido`**          |        |        |   X    |        |   X    |        |        |        |        |
| **CHECK `chk_fechas_oferta`**          |        |        |        |        |        |   X    |        |        |        |
| **`t_limiteDeudaCliente`**             |   X    |        |        |        |        |        |        |        |        |
| **`t_limitePedidosEmpleadoInsert/Update`** |    |   X    |        |        |        |        |        |        |        |
| **`t_plazoDevolucion`**                |        |        |   X    |        |        |        |        |        |        |
| **`t_limitePagosMultiples`**           |        |        |        |   X    |        |        |        |        |        |
| **`t_pagoInicialEnvio`**               |        |        |        |        |   X    |        |        |        |        |
| **`t_precioUnitarioOferta`**           |        |        |        |        |        |   X    |        |        |        |
| **`t_tallaCategoriaProducto`**         |        |        |        |        |        |        |   X    |        |        |
| **`t_resenaSoloComercio`**             |        |        |        |        |        |        |        |   X    |        |
| **`t_colorSecundarioDistinto`**        |        |        |        |        |        |        |        |        |   X    |

Se consideran todos los tipos de restricciones declarativas, es decir, las definidas en las instrucciones `CREATE TABLE`.

---

## Referencias

- **Material docente de IISSI-1** (Universidad de Sevilla, Departamento de Lenguajes y Sistemas Informáticos): *Tema 4: Requisitos para sistemas de información*, *Modelado conceptual UML* y *Transformación al modelo relacional en 3FN*.
- **Documentación oficial de MariaDB**: [MariaDB Knowledge Base — SQL Statements, Stored Routines & Triggers](https://mariadb.com/kb/en/documentation/).
- **Lucidchart**: Herramienta empleada para el diseño y exportación de los diagramas de clases UML del proyecto (`imagenes/kumafu_UML_9.svg`).
- **Normativa del proyecto**: [NORMA.md](NORMA.md).
