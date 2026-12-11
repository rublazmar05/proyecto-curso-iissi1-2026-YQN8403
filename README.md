# Tienda de ropa en línea KUMAFU

![Logo tienda](imagenes/slogan%20tienda.jpeg)

## Miembros del grupo L1-DF-AM-1 (2026)

1. Moguel Prado, José
2. Lázaro Marín, Rubén
3. Ramírez Fabra, Javier
4. Sicard Muñoz, Carlos

## 1. Introducción al problema

Este proyecto tiene como objetivo diseñar y desarrollar el sistema de información de KUMAFU, una tienda en línea especializada en la venta de ropa, como sudaderas, camisetas y pantalones. El negocio busca digitalizar y automatizar su proceso de venta y mejorar la interacción con los proveedores, encargados de abastecer el inventario, y con los clientes, que utilizarán una interfaz web.

La tienda contará con:

1. Proveedores internos y externos que suministrarán los productos.
2. Una interfaz para realizar pedidos.
3. Opciones para solicitar devoluciones y enviar valoraciones.

### Situación actual y problemas detectados

El principal problema de la gestión actual de la tienda son los cuellos de botella operativos, que dificultan su crecimiento y escalabilidad.

1. **Falta de trazabilidad de las ventas:** No hay un proceso claro para hacer seguimiento de las compras. Los clientes tampoco disponen de un carrito persistente que conserve su estado (activo, abandonado o convertido en pedido).
2. **Gestión manual de pagos y estados:** El procesamiento de los pagos y el seguimiento de los pedidos (desde el pago pendiente hasta la entrega o devolución) carecen de automatización y de trazabilidad financiera.
3. **Gestión ineficiente de las devoluciones:** El proceso no está definido con suficiente claridad, lo que puede generar conflictos con los plazos y disputas sobre los reembolsos.
4. **Falta de valoraciones:** La tienda no dispone de un sistema integrado para conocer la satisfacción de los clientes con los productos adquiridos.

### Expectativas y solución propuesta

Para resolver estas carencias, se desarrollará un sistema integral que cubra el ciclo de vida de la compra. La solución incluirá:

- **Gestión de usuarios y catálogo:** Los usuarios registrados podrán consultar un catálogo de productos con tallas (de XS a XL y talla única) y colores disponibles. El sistema controlará el stock de cada producto.
- **Proceso de compra:** El sistema ofrecerá un carrito temporal que podrá convertirse en un pedido. También registrará los pagos y permitirá utilizar distintos métodos, como Visa, Mastercard, PayPal, Apple Pay y Google Pay.
- **Gestión de devoluciones:** Habrá un módulo para solicitar devoluciones y gestionar reembolsos. Las solicitudes podrán realizarse durante los 30 días posteriores a la compra.
- **Valoraciones y ofertas:** Los usuarios podrán valorar los productos del 1 al 5 y dejar un comentario. Además, el sistema ofrecerá promociones temporales con descuentos aplicados al precio de los productos.

## 2. Glosario de términos

Este glosario recoge los términos del dominio de KUMAFU necesarios para comprender la lógica del negocio y las entidades del modelo:

- **Carrito de compra:** Contenedor temporal que agrupa los productos que un usuario desea adquirir. Puede estar activo, abandonado o convertido en un pedido.
- **Devolución:** Proceso iniciado por el usuario para devolver un pedido y solicitar un reembolso. La solicitud debe realizarse durante los 30 días posteriores a la compra.
- **Ítem de carrito:** Línea del carrito que indica un producto y la cantidad que el usuario desea adquirir. Todo carrito debe contener al menos un ítem.
- **Oferta:** Promoción con fechas de inicio y fin que aplica un descuento superior a cero a determinados productos del catálogo.
- **Pago:** Transacción económica asociada a un pedido. Incluye un identificador de transacción y se realiza mediante alguno de los métodos de pago admitidos.
- **Pedido:** Registro que confirma la intención de compra del usuario. Agrupa los productos seleccionados y calcula el total a partir de sus precios en el momento de la compra.
- **Valoración:** Opinión de un usuario sobre un producto adquirido, compuesta por una puntuación del 1 al 5 y un comentario. Debe aprobarse antes de hacerse pública.
- **Gastos de envío:** Coste adicional que se abonará al realizar un pedido a domicilio.
- **Marketing:** Publicidad o técnicas que utiliza la marca para promocionarse.
- **Talla:** Tamaño o medida de una prenda o accesorio.
- **Producto o prenda:** Artículo de ropa que vende KUMAFU. Tiene una talla de XS a XL o talla única, un color, un precio actual y una cantidad disponible en el almacén, que no puede ser negativa.

![Ejemplo camiseta logo](imagenes/camiseta%20logo.jpeg)
- **Baggy:** Tallaje de la prenda más holgada de lo normal.

![Ejemplo baggy](imagenes/baggy.jpg)
- **Denim:** Tono del color de un pantalón vaquero.

![Ejemplo denim](imagenes/denim.jpg)
- **Oversize:** Tallaje de una prenda más larga o grande de lo normal.

![Ejemplo oversize](imagenes/oversize.jpg)
- **Cargo:** Tipo de pantalón con varios bolsillos. Tienen más volumen de tamaño.

![Ejemplo cargo](imagenes/cargo.png)
- **Hoodie:** Término con el cual podemos referir a una sudadera con capucha.

![Ejemplo hoodie](imagenes/hoodie.jpg)
- **Joggers:** Tipo de pantalón largo el cual está ajustado en la zona de los tobillos.

![Ejemplo joggers](imagenes/joggers.jpg)


## 3. Visión general del sistema

### 3.1. Requisitos generales

#### OBJ-001: Gestionar las cuentas de usuario
- **Como:** Administrador.
- **Quiero:** Tener la capacidad para gestionar la información de la cuenta de todos los usuarios.
- **Para:** Conocer la informacion del cliente y posibles eliminaciones de usuario.

#### OBJ-002: Gestionar su cuenta un usuario
- **Como:** Cliente.
- **Quiero:** Tener la capacidad para gestionar la información de su propia cuenta.
- **Para:** Su uso en los pedidos a realizar (dirección deseada, horarios de llegada del pedido, etc.).

#### OBJ-003: Control de los pedidos
- **Como:** Encargado de almacén.
- **Quiero:** Saber de que manera se está realizando cada pedido.
- **Para:** mantener una buena trazabilidad entre cada pedido.

#### OBJ-004: Gestionar los productos
- **Como:** Gerente de la tienda.
- **Quiero:** Mantener actualizado el stock las prendas que se encuentran disponibles.
- **Para:** Que el cliente conozca la disponibilidad del producto y el stock restante del mismo.

#### OBJ-005: Gestionar las devoluciones
- **Como:** Gerente de la tienda.
- **Quiero:** Ofrecer un servicio seguro y eficaz de devoluciones.
- **Para:** Que el cliente disponga de facilidades si hay algún problema con el envío o el reparto (producto defectuoso, mensajes de envío realizado fraudulentos, etc.).

#### OBJ-006: Valoración de pedidos
- **Como:** Cliente.
- **Quiero:** Tener la capacidad para valorar la calidad del envío y producto.
- **Para:** Mostrar mi descontento o aprobación con el servicio recibido.


### 3.2. Usuarios del sistema

- Administrador: Gestiona la configuración del sistema y tiene la totalidad de su control.

- Gerente de la tienda: Supervisa el día a día, revisa que prendas son las más vendidas y controla que haya stock suficiente de las prendas.

- Encargado de almacén: Recibe la mercancía nueva y se encarga de revisar su calidad, ingresa las prendas con sus respectivos códigos de barras y talla y prepara los pedidos para su envío.

- Cliente: Podrá realizar pedidos, navegar por la web,proponer una ubicación donde se entregará su pedido si así lo desea y realizar devoluciones si está dentro del plazo delimitado de 30 días.

- Empresa de envío: Tendrá la información del cliente para saber dónde entregar el pedido y a nombre de quién para que no haya problemas de entrega a otras personas, equivocaciones, etc. 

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

#### R.F.6. Disponibilidad de los productos

- **Como:** encargado del almacén.
- **Quiero:** conocer la disponibilidad de los productos de forma visual.
- **Para:** gestionar las caídas de existencias más ágilmente.

#### R.F.7. Inserción de productos en diferentes colores

- **Como:** administrador.
- **Quiero:** poder insertar un producto ya existente, pero indicando otra gama de colores (el primario y hasta otros tres secundarios), teniendo las mismas características que su otro color, exceptuando el stock que debe estar a cero en todas sus tallas y que al final del nombre del producto nuevo las 3 primeras letras del nuevo color primario.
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
- **Quiero:** borrar todas las líneas de pedido con su pedido correspondiente de todos los pedidos cuya fecha de realización sea anterior a una determinada fecha.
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

#### R.F.14. Agilización sobre el pago de deudas

- **Como:** cliente.
- **Quiero:** que exista una función que me permita pagar todas las deudas en un solo paso.
- **Para:** tener una interfaz más amistosa con la aplicación.

#### R.F.15. Promoción de temporada

- **Como:** administrador.
- **Quiero:** que dada una temporada, se cree una oferta de hasta un 20% para cada prenda que pertenezca a esa temporada, terminando cuando el empleado indique.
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
- **Quiero:** que dado un porcentaje se incremente el sueldo de un empleado indicado siempre y cuando haya gestionado pedidos con un importe total entre todos superior a 5000€.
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
- El local en el que trabaja, si tiene uno asignado

**Pruebas de aceptación**

- Se registra un empleado nuevo, se pide un listado de empleados y aparece el empleado nuevo con su fecha de incorporación, salario y valoración media.
- Se modifican los datos de un empleado, se pide un listado de empleados y aparece el empleado con los datos modificados.
- Se elimina un empleado, se pide un listado de empleados y aparece como eliminado.
- No se permiten registros de empleados nuevos ni modificaciones que dejen sin valor la fecha de incorporación, el salario o sus datos de usuario.
- Se intenta registrar un usuario como empleado cuando ya está registrado como cliente y se recibe un mensaje de error.

##### R.I.04. Información sobre pedidos

Como encargado de almacén,
quiero disponer de la siguiente información sobre los pedidos:
- El cliente que realiza el pedido
- El empleado que gestiona el pedido, si tiene uno asignado
- El local que gestiona el pedido
- La fecha en la que se realizó el pedido
- La fecha de envío, si se ha producido
- La fecha de entrega, si se ha producido
- La dirección de entrega del pedido
- La valoración y el comentario del cliente, si se han registrado
- El precio total del pedido
- El estado del pedido (procesando pedido, en camino, entregado o cancelado)
- El importe pendiente por pagar y el estado del pago (pendiente o completo)
- Los productos incluidos en el pedido a través de sus líneas de pedido
- Los pagos realizados sobre el pedido
- La devolución asociada, si se ha solicitado

**Pruebas de aceptación**

- Se registra un pedido nuevo asociado a un cliente y a un local, se pide un listado de pedidos y aparece el pedido nuevo.
- Se modifican los datos de un pedido (como su fecha de envío, fecha de entrega, dirección de entrega, valoración, comentario o empleado asignado), se pide un listado de pedidos y aparece con los datos modificados.
- Se elimina un pedido, se pide un listado de pedidos y aparece como eliminado.
- No se permiten registros de pedidos nuevos ni modificaciones que dejen sin valor el cliente, el local, la dirección de entrega o la fecha de realización; en cambio, se permite dejar vacías la fecha de envío, la fecha de entrega, la valoración, el comentario y el empleado asignado.

##### R.I.05. Información sobre líneas de pedido

Como encargado de almacén,
quiero disponer de la siguiente información sobre las líneas de pedido:
- El pedido al que pertenece la línea
- El producto incluido en la línea
- La cantidad solicitada del producto
- El precio unitario aplicado al producto en el pedido

**Pruebas de aceptación**

- Se registra una línea de pedido nueva asociando un pedido y un producto, se consulta el detalle del pedido y aparece la línea nueva.
- Se modifica la cantidad de una línea de pedido, se consulta el detalle del pedido y aparece con la cantidad modificada.
- Se elimina una línea de pedido, se consulta el detalle del pedido y deja de aparecer.
- No se permiten registros ni modificaciones de líneas de pedido que dejen sin valor el pedido, el producto, la cantidad o el precio unitario.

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
- El precio y el stock disponible en almacén
- La disponibilidad del producto
- El color del producto
- Las ofertas aplicadas al producto
- Los pedidos en los que aparece incluido el producto
- Para cada calzado:
  - La talla numérica del calzado
- Para cada prenda:
  - La temporada (primavera, verano, otoño o invierno)
  - La talla de prenda que posee
- Para cada accesorio:
  - Si es electrónico o no

**Pruebas de aceptación**

- Se registra un producto nuevo (calzado, prenda o accesorio), se pide un listado de productos y aparece el producto nuevo con su disponibilidad.
- Se modifican los datos de un producto, se pide un listado de productos y aparece el producto con los datos modificados.
- Se elimina un producto, se pide un listado de productos y aparece como eliminado.
- No se permiten registros de productos nuevos ni modificaciones que dejen sin valor el nombre, el precio, el stock, el color o el dato específico de su categoría; sí se permite dejar vacías la descripción y la valoración.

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
- Los productos que son de dicho color

**Pruebas de aceptación**

- Se registra un color nuevo, se pide un listado de colores y aparece el color nuevo.
- Se modifica el nombre de un color, se pide un listado de colores y aparece con el nombre modificado.
- Se elimina un color sin productos asociados, se pide un listado de colores y aparece como eliminado.
- No se permiten registros de colores nuevos ni modificaciones que dejen sin valor el nombre.

##### R.I.11. Información sobre tallas de prenda

Como gerente de la tienda,
quiero disponer de la siguiente información sobre las tallas de prenda:
- El nombre de la talla
- Las prendas que poseen dicha talla

**Pruebas de aceptación**

- Se registra una talla de prenda nueva, se pide un listado de tallas y aparece la talla nueva.
- Se modifica el nombre de una talla de prenda, se pide un listado de tallas y aparece con el nombre modificado.
- Se elimina una talla de prenda sin prendas asociadas, se pide un listado de tallas y aparece como eliminada.
- Se intenta registrar una talla de prenda con un nombre ya registrado o dejando sin valor el nombre y se recibe un mensaje de error.

##### R.I.12. Información sobre locales

Como administrador,
quiero disponer de la siguiente información sobre los locales:
- La calle en la que se encuentra el local
- La ciudad a la que pertenece el local, si se indica
- El tipo de local (almacén o comercio)
- Los empleados que trabajan en el local
- Los pedidos que gestiona el local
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
- El comentario de la reseña, si se proporciona
- La valoración otorgada

**Pruebas de aceptación**

- Se registra una reseña nueva sobre un comercio, se pide un listado de reseñas y aparece la reseña nueva.
- Se modifican los datos de una reseña, se pide un listado de reseñas y aparece con los datos modificados.
- Se elimina una reseña, se pide un listado de reseñas y aparece como eliminada.
- No se permiten registros de reseñas nuevas ni modificaciones que dejen sin valor el local o el asunto, ni con una valoración fuera del rango permitido.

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
quiero que la deuda de los clientes nunca sea superior a 4000 euros, para evitar perdidas financieras elevadas en caso de que un cliente tarde en pagar sus deudas.

##### R.N.002. Limitación de gestiones de pedido

Como jefe de recursos humanos,
quiero que los empleados no puedan gestionar más de 5 pedidos en curso, para evitar sobrecarga de trabajo y garantizar la gestión de cada pedido de la forma más centrada posible.

##### R.N.003. Tiempo de devolución

Como director de marketing,
quiero que solo se pueda devolver un producto si han pasado menos de 30 días, para no dar un márgen de prueba de los productos Kumafu demasiado alto.

##### R.N.004. Limitaciones de pagos múltiples

Como jefe de Kumafu,
quiero prohibir que los pedidos de importe total inferior a 500 euros se hagan con más de un pago, para reducir el número de deudas a la venta al pormenor.

##### R.N.005. Pago inicial en pedidos

Como jefe de Kumafu,
quiero que no se pueda empezar a enviar un pedido hasta que se haya pagado un 40% del valor de este, para afianzar la compra con el cliente.

### 4.2. Mapa de historias de usuario (opcional)

### 4.3. Requisitos no funcionales (opcional)

#### R.N.F.01. Tiempo de respuesta en consultas del catálogo

- **Como:** Cliente.
- **Quiero:** Que las consultas y el filtrado de productos por nombre, precio o disponibilidad respondan en menos de 2 segundos.
- **Para:** Navegar por el catálogo de forma fluida sin tiempos de espera que dificulten la compra.

#### R.N.F.02. Protección de credenciales y datos de acceso

- **Como:** Administrador.
- **Quiero:** Que las contraseñas de los usuarios (`password`) se almacenen de forma cifrada y que nunca se expongan en texto plano en las consultas del sistema.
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

![Diagrama de clases UML del sistema KUMAFU](imagenes/kumafu_UML_8_1.svg)

### 5.2. Escenarios de prueba

A continuación se presentan tres escenarios de prueba que validan el comportamiento del modelo conceptual mediante descripciones textuales.

---

#### Escenarios de prueba de la RN-001

**Casos positivos**

- Un cliente sin deudas con la empresa introduce en la linea de pedido 100 chaquetas a 40 euros cada una.
- Un cliente con una deuda calculada de 2000 euros hacia la empresa introduce una linea de pedido con un valor total de 1999'99 euros.

**Casos negativos**

- Salta una excepción esperada cuando un cliente con una deuda de 4980 euros intenta introducir una linea de pedido de 1 pantalón a 30 euros.

#### Escenarios de prueba de la RN-002

**Casos positivos**

- Un empleado de la empresa está a cargo de 3 pedidos y llega una petición para realizar otro pedido más.
- Un empleado de la empresa no tiene ningún pedido asociado y le llegan 4 peticiones al mismo tiempo para encargarse de 4 pedidos.

**Casos negativos**

- Salta una excepcion esperada cuando un empleado está a cargo de 2 pedidos y llega una petición para encargarse de 3 pedidos más.

#### Escenarios de prueba de la RN-003

**Casos positivos**

- Un cliente trata de hacer una devolución a la semana de comprar el producto.
- Un cliente trata de hacer una devolución a los 29 días de comprar el producto a las 23:59:50 de la noche.

**Casos negativos**

- Salta una excepción esperada cuando un cliente trata de hacer una devolución dos meses después de comprar el producto.

#### Escenarios de prueba de la RN-004

**Casos positivos**

- Un cliente trata de hacer un pago menor a 500.00 euros en un solo plazo.
- Un cliente trata de hacer un pago de 2499.99 euros en 3 plazos distintos de 833.33 euros cada uno.

**Casos negativos**

- Salta una excepción esperada cuando un cliente trata de hacer un pago de 200.00 euros en más de un plazo.

#### Escenarios de prueba de la RN-005

**Casos positivos**

- Un empleado envía un pedido de 80.00 euros después que el cliente pague la cantidad íntegra del mismo.
- Un empleado envía un pedido de 120.00 euros después que el cliente pague 50.00 euros del mismo.

**Casos negativos**

- Salta una excepción esperada si un empleado envía un pedido de 160.00 euros después de que el cliente pague solo 20.00 euros del mismo.

---

## 6. Matrices de trazabilidad

Matriz de trazabilidad entre los objetivos generales y los requisitos de información y reglas de negocio:

|            | OBJ-001 | OBJ-002 | OBJ-003 | OBJ-004 | OBJ-005 | OBJ-006 |
| :--------- | :-----: | :-----: | :-----: | :-----: | :-----: | :-----: |
| **RI-01**  |    X    |    X    |    X    |         |         |         |
| **RI-02**  |         |    X    |    X    |         |    X    |    X    |
| **RI-03**  |         |         |    X    |    X    |         |         |
| **RI-04**  |         |    X    |    X    |         |         |         |
| **RI-05**  |         |         |         |    X    |         |    X    |
| **RI-06**  |         |    X    |    X    |         |    X    |         |
| **RN-001** |         |         |    X    |         |         |         |
| **RN-002** |         |         |    X    |         |         |         |
| **RN-003** |         |         |         |         |    X    |         |
| **RN-004** |         |         |    X    |         |         |         |

Matriz de trazabilidad entre los requisitos funcionales y los requisitos de información y reglas de negocio:

|            | RI-01 | RI-02 | RI-03 | RI-04 | RI-05 | RI-06 | RN-001 | RN-002 | RN-003 | RN-004 |
| :--------- | :---: | :---: | :---: | :---: | :---: | :---: | :----: | :----: | :----: | :----: |
| **RF-1.1** |   X   |       |       |       |       |       |        |        |        |        |
| **RF-1.2** |   X   |       |       |       |       |       |        |        |        |        |
| **RF-1.3** |   X   |       |       |       |       |       |        |        |        |        |
| **RF-1.4** |   X   |   X   |       |       |       |       |        |        |        |        |
| **RF-2.1** |   X   |       |       |       |       |       |        |        |        |        |
| **RF-2.2** |   X   |       |       |   X   |       |       |        |        |        |        |
| **RF-2.3** |   X   |       |       |       |       |       |        |        |        |        |
| **RF-2.4** |   X   |   X   |       |       |       |       |        |        |        |        |
| **RF-3.1** |   X   |   X   |   X   |       |   X   |       |   X    |   X    |        |        |
| **RF-3.2** |   X   |   X   |   X   |   X   |   X   |       |        |        |        |        |
| **RF-3.3** |   X   |   X   |       |   X   |       |       |        |   X    |        |   X    |
| **RF-3.4** |       |   X   |   X   |   X   |       |       |        |        |        |        |
| **RF-4.1** |       |       |       |       |   X   |       |        |        |        |        |
| **RF-4.2** |       |       |       |       |   X   |       |        |        |        |        |
| **RF-4.3** |       |       |       |       |   X   |       |        |        |        |        |
| **RF-4.4** |       |       |   X   |       |   X   |       |        |        |        |        |
| **RF-5.1** |   X   |   X   |       |       |       |   X   |        |        |   X    |        |
| **RF-5.2** |   X   |   X   |       |       |       |   X   |        |        |        |        |
| **RF-5.3** |       |   X   |       |       |       |   X   |        |        |        |        |
| **RF-5.4** |       |   X   |       |       |       |   X   |        |        |        |        |
| **RF-6.1** |   X   |   X   |       |       |       |       |        |        |        |        |
| **RF-6.2** |   X   |   X   |       |       |       |       |        |        |        |        |
| **RF-6.3** |   X   |   X   |       |       |       |       |        |        |        |        |
| **RF-6.4** |   X   |   X   |       |       |       |       |        |        |        |        |

Matriz de trazabilidad entre los elementos del modelo conceptual y los requisitos de información y reglas de negocio:

|            | Usuario | Cliente | Empleado | Pedido | LineaPedido | Producto | Pago  | Devolucion | Asoc. solicita (Pedido) | Asoc. gestiona | Asoc. Contiene | Asoc. tiene (Pago) | Asoc. solicita (Devolucion) | Restr. RN-001 | Restr. RN-002 | Restr. RN-003 | Restr. RN-004 |
| :--------- | :-----: | :-----: | :------: | :----: | :---------: | :------: | :---: | :--------: | :---------------------: | :------------: | :------------: | :----------------: | :-------------------------: | :-----------: | :-----------: | :-----------: | :-----------: |
| **RI-01**  |    X    |    X    |    X     |   X    |             |          |       |            |            X            |       X        |                |                    |                             |       X       |       X       |               |               |
| **RI-02**  |         |    X    |    X     |   X    |      X      |          |   X   |     X      |            X            |       X        |       X        |         X          |              X              |       X       |       X       |       X       |       X       |
| **RI-03**  |         |         |          |   X    |      X      |    X     |       |            |                         |                |       X        |                    |                             |               |               |               |               |
| **RI-04**  |         |         |          |   X    |             |          |   X   |            |                         |                |                |         X          |                             |               |               |               |       X       |
| **RI-05**  |         |         |          |        |      X      |    X     |       |            |                         |                |       X        |                    |                             |               |               |               |               |
| **RI-06**  |         |         |          |   X    |             |          |       |     X      |                         |                |                |                    |              X              |               |               |       X       |               |
| **RN-001** |         |    X    |          |   X    |             |          |   X   |            |            X            |                |                |         X          |                             |       X       |               |               |               |
| **RN-002** |         |         |    X     |   X    |             |          |       |            |                         |       X        |                |                    |                             |               |       X       |               |               |
| **RN-003** |         |         |          |   X    |             |          |       |     X      |                         |                |                |                    |              X              |               |               |       X       |               |
| **RN-004** |         |         |          |   X    |             |          |   X   |            |                         |                |                |         X          |                             |               |               |               |       X       |

---

## 7. Modelo relacional en 3FN
- **Usuarios**(!id, #email, nombre, password, telefono)
- **Clientes**(!id, @usuarioId, direccionEnvio)
- **ComunidadesAutonomas**(!id, nombre)
- **Ciudades**(!id, @comunidadAutonomaId, nombre)
- **Locales**(!id, @ciudadId, calle, tipo)
- **Reseñas**(!id, @clienteId, @localId, asunto, comentario, valoracion)
- **Empleados**(!id, @usuarioId, @localId, fechaIncorporación, salario)
- **Pedidos**(!id, @clienteId, @empleadoId, @localId fechaEnvio, fechaEntrega, valoración, comentario)
- **Colores**(!id, #nombre)
- **Productos**(!id, @colorPrimarioId nombre, descripción, valoración, precioUnitario)
- **Colores**(!id, #nombre)
- **ColoresSecundarios**(!id, @productoId, @colorId)
- **Calzados**(!id, @productoId, talla)
- **Prendas**(!id, @productoId, temporada)
- **Accesorio**(!id, @productoId, esElectronico)
- **LineasPedido**(!id, #(@pedidoId, @productoId), precioUnitario, cantidadProducto)
- **Pagos**(!id, @pedidoId, cantidad)
- **Devoluciones**(!id, @pedidoId, fechaSolicitud, descripción)
- **Ofertas**(!id, @productoId, descuento, fechaInicio, fechaFin)
  
### 7.1. Justificación de la estrategia de transformación de jerarquías

Si se identificaron jerarquías en el modelo conceptual, se debe justificar la estrategia utilizada para transformarlas.

## 8. Matriz de trazabilidad entre el modelo conceptual y SQL (opcional)

La matriz debe relacionar las restricciones del modelo conceptual con los elementos del modelo tecnológico en SQL, como disparadores y restricciones declarativas. Para el entregable 3, se deben incluir las reglas de negocio y su implementación mediante restricciones o disparadores.

|                          | Restricción 1 | Restricción 2 | Restricción 3 | Restricción 4 | Restricción 5 |
| :----------------------- | :------------ | :------------ | :------------ | :------------ | :------------ |
| Usuarios                 | X             | X             |               |               |               |
| Clientes                 | X             |               |               |               |               |
| Empleados                |               | X             |               |               |               |
| Productos                |               | X             |               |               |               |
| Pedidos                  | X             |               | X             | X             | X             |
| LineasPedido             | X             |               |               | X             | X             |
| Pagos                    | X             |               |               | X             | X             |
| Devoluciones             |               |               | X             |               |               |
| Valoración 1-10          |               |               |               |               |               |
| Salario>0                |               |               |               |               |               |
| PrecioUnitario>=0        | X             |               |               | X             | X             |
| cantidadProducto>0       | X             |               |               | X             | X             |
| importe>0                | X             |               |               | X             | X             |
| t_limiteDeudaCliente     | X             |               |               |               |               |
| t_limitePedidosEmpleado  |               | X             |               |               |               |
| TRIG-3                   |               |               | X             |               |               |
| TRIG-4                   |               |               |               | X             |               |
| TRIG-5                   |               |               |               |               | X             |

Se consideran todos los tipos de restricciones declarativas, es decir, las definidas en las instrucciones `CREATE TABLE`.

---

## Referencias
