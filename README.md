# Trabajo Práctico de Gestión de Datos
Trabajo Práctico Grupal desarrollado en el 1er cuatrimestre del año 2026, en la materia Gestión de Datos de la Universidad Tecnológica Nacional
Este trabajo práctico se basa en simular la implementación de un modelo de gestión de viajes. Se divide en 3 partes, el desarrollo del diseño inicial, la migración de los datos del modelo original al nuevo y el desarrollo de herramientas de Inteligencia de Negocios.

## Diseño Inicial
Para la primera parte el enunciado provee un texto que funciona como relevamiento de las actividades de la empresa y sus necesidades a la hora de desarrollar el nuevo modelo. A partir de esta información nuestro equipo confeccionó un Diagrama de Entidad Relación según las especificaciones dadas [DER.jpg]. Una vez aprobado dicho diagrama se pasó al armado de las tablas correspondientes [script_creacion_inicial.sql] para luego proceder al siguiente paso, la migración de datos.

## Migración de Datos
Una vez armada la base del nuevo modelo utilizamos nuestros conocimientos de Transact SQL para realizar diversas funciones auxiliares para la migración de los datos del modelo original, una tabla maestra proporcionada por la cátedra que contenía toda la información des-normalizada, y los agregamos al archivo scipt_creacion_inicial.sql 

## Inteligencia de Negocios
El último paso era crear, a partir del nuevo modelo desarrollado, una base de datos relacional según las especificaciones del enunciado [DER_BI.jpg]. Las vistas creadas permitían visualizar, entre otras cosas:
- *Distribución de Facturación*: Porcentaje de facturación correspondiente a cada tipo de servicio (ventas directas o propuestas a medida), para cada cuatrimestre de cada año.
- *Tiempo promedio de respuesta*: Tiempo promedio (en días) entre la fecha de solicitud y la fecha de emisión de la propuesta. Segmentado por rango etario del agente y mes.
- *Ranking de aspectos mejor y peor valorados*: Promedio de puntaje por aspecto evaluado, permitiendo identificar los aspectos con mejor y peor valoración en cada cuatrimestre.
- *Satisfacción promedio por agente*: Puntaje promedio obtenido en las encuestas, segmentado por rango etario del agente y mes.
