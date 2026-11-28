USE GD1C2026
GO

CREATE SCHEMA LAS_MEDUSAS_DE_BOB
GO

-----------------------------------------------------------------------------------------------------------------------------------------------
--Provincia

CREATE TABLE LAS_MEDUSAS_DE_BOB.Provincia (
	ID_Provincia 		smallint PRIMARY KEY IDENTITY(1,1),
	Nombre_Provincia 	nvarchar(255) NOT NULL
);
GO

--Localidad

CREATE TABLE LAS_MEDUSAS_DE_BOB.Localidad (
	ID_Localidad 		int PRIMARY KEY IDENTITY(1,1),
	Nombre_Localidad 	nvarchar(255) NOT NULL,
    ID_Provincia 		smallint NOT NULL REFERENCES LAS_MEDUSAS_DE_BOB.Provincia
);
GO

--Agencia
CREATE TABLE LAS_MEDUSAS_DE_BOB.Agencia(
	Nro_Agencia 	bigint PRIMARY KEY CHECK(Nro_Agencia >= 0),
	Direccion 		nvarchar(255) NOT NULL,
	ID_Localidad 	int NOT NULL REFERENCES LAS_MEDUSAS_DE_BOB.Localidad,
	Telefono 		nvarchar(255) NOT NULL,
	Mail 			nvarchar(255) NOT NULL
);
GO

--Agente
CREATE TABLE LAS_MEDUSAS_DE_BOB.Agente(
	Legajo_Agente 		bigint PRIMARY KEY CHECK(Legajo_Agente >= 0),
	Nombre 				nvarchar(255) NOT NULL,
	Apellido 			nvarchar(255) NOT NULL,
	DNI_Agente 			nvarchar(255) NOT NULL,
    Fecha_Nacimiento 	DATE NOT NULL,
	Telefono 			nvarchar(255) NOT NULL,
	Mail 				nvarchar(255) NOT NULL,
	Direccion 			nvarchar(255) NOT NULL,
	ID_Localidad 		int NOT NULL REFERENCES LAS_MEDUSAS_DE_BOB.Localidad,
	Nro_Agencia 		bigint NOT NULL REFERENCES LAS_MEDUSAS_DE_BOB.Agencia
);
GO

-- Cliente
CREATE TABLE LAS_MEDUSAS_DE_BOB.Cliente(
	Cod_Cliente 		smallint IDENTITY(1,1) PRIMARY KEY,
	DNI_Cliente 		nvarchar(255),
	Nombre 				nvarchar(255) NOT NULL,
	Apellido 			nvarchar(255) NOT NULL,
	Telefono 			nvarchar(255) NOT NULL,
	Mail 				nvarchar(255) NOT NULL,
	Direccion 			nvarchar(255) NOT NULL,
	ID_Localidad 		int NOT NULL REFERENCES LAS_MEDUSAS_DE_BOB.Localidad,
	Fecha_Nacimiento 	date NOT NULL
);
GO

	
--Aspecto
CREATE TABLE LAS_MEDUSAS_DE_BOB.Aspecto(
	ID_Aspecto 		SMALLINT IDENTITY(1,1) PRIMARY KEY,
	Nombre_Aspecto	NVARCHAR(255) NOT NULL
);
GO

--Encuesta
CREATE TABLE LAS_MEDUSAS_DE_BOB.Encuesta(
	Codigo_Encuesta		BIGINT PRIMARY KEY CHECK (Codigo_Encuesta >= 0),
	Cod_Cliente			SMALLINT REFERENCES LAS_MEDUSAS_DE_BOB.Cliente,
	Legajo_Agente		BIGINT NOT NULL REFERENCES LAS_MEDUSAS_DE_BOB.Agente,
	Fecha_Encuesta		DATE NOT NULL DEFAULT GETDATE(),
	Encuesta_Comentario	NVARCHAR(MAX) NOT NULL
);
GO

--Aspecto Encuesta
CREATE TABLE LAS_MEDUSAS_DE_BOB.Aspecto_Encuesta(
	ID_Aspecto		SMALLINT REFERENCES LAS_MEDUSAS_DE_BOB.Aspecto,
	Codigo_Encuesta	BIGINT REFERENCES LAS_MEDUSAS_DE_BOB.Encuesta,
	Aspecto_Puntaje	INT NOT NULL CHECK(Aspecto_Puntaje BETWEEN 1 AND 5),
	PRIMARY KEY (ID_Aspecto, Codigo_Encuesta)
);
GO

--Canal Venta
CREATE TABLE LAS_MEDUSAS_DE_BOB.Canal_Venta(
	Codigo_Canal 	SMALLINT PRIMARY KEY IDENTITY(1,1),
	Nombre_Canal	NVARCHAR(255) NOT NULL
);
GO

--Pais
CREATE TABLE LAS_MEDUSAS_DE_BOB.Pais(
	ID_Pais 	SMALLINT IDENTITY(1,1) PRIMARY KEY,
	Nombre_Pais NVARCHAR(255) NOT NULL
);
GO

--Estado
CREATE TABLE LAS_MEDUSAS_DE_BOB.Estado(
	Codigo_Estado 	SMALLINT IDENTITY(1,1) PRIMARY KEY,
	Estado 			NVARCHAR(255) NOT NULL
);
GO

--Ciudad
CREATE TABLE LAS_MEDUSAS_DE_BOB.Ciudad(
	ID_Ciudad 		BIGINT IDENTITY(1,1) PRIMARY KEY,
	Nombre_Ciudad 	NVARCHAR(255) NOT NULL,
	ID_Pais 		SMALLINT NOT NULL REFERENCES LAS_MEDUSAS_DE_BOB.Pais
);
GO

--Hospedaje
CREATE TABLE  LAS_MEDUSAS_DE_BOB.Hospedaje(
	ID_Hospedaje 		BIGINT IDENTITY(1,1) PRIMARY KEY,
	ID_Ciudad 			BIGINT NOT NULL REFERENCES LAS_MEDUSAS_DE_BOB.Ciudad,
	Nombre 				NVARCHAR(255) NOT NULL,
	Direccion 			NVARCHAR(255) NOT NULL,
	Horario_Check_In 	NVARCHAR(50) NOT NULL,
	Horario_Check_Out 	NVARCHAR(50) NOT NULL,
	Incluye_Desayuno 	BIT NOT NULL
	)
GO

--Habitacion
CREATE TABLE  LAS_MEDUSAS_DE_BOB.Habitacion(
	ID_Hospedaje 		BIGINT REFERENCES LAS_MEDUSAS_DE_BOB.Hospedaje,
	Nombre_Habitacion 	NVARCHAR(255),
	Descripcion 		NVARCHAR(MAX) NOT NULL,
	Precio_Noche 		DECIMAL(18,2) NOT NULL CHECK (Precio_Noche >= 0),
	PRIMARY KEY(ID_Hospedaje, Nombre_Habitacion)
	)
GO

--Solicitud
CREATE TABLE  LAS_MEDUSAS_DE_BOB.Solicitud(
	Nro_Solicitud 			BIGINT PRIMARY KEY,
	Cod_Cliente				SMALLINT REFERENCES LAS_MEDUSAS_DE_BOB.Cliente,
	Legajo_Agente 			BIGINT NOT NULL REFERENCES LAS_MEDUSAS_DE_BOB.Agente,
	Fecha_Solicitud 		DATE NOT NULL DEFAULT GETDATE(),
	Fecha_Inicio_Tentativa 	DATE NOT NULL,
	Fecha_Fin_Tentativa 	DATE NOT NULL,
	Cantidad_pasajeros 		INT NOT NULL CHECK(Cantidad_pasajeros > 0),
	Presupuesto_Estimado 	DECIMAL(18,2) NOT NULL CHECK(Presupuesto_Estimado > 0),
    Observaciones 			NVARCHAR(MAX) NOT NULL,
	CHECK (Fecha_Fin_Tentativa > Fecha_Inicio_Tentativa)
	)
GO

--Detalle Solicitud
CREATE TABLE LAS_MEDUSAS_DE_BOB.Detalle_Solicitud(
	Nro_Solicitud 	BIGINT REFERENCES LAS_MEDUSAS_DE_BOB.Solicitud,
	Nro_Detalle 	SMALLINT IDENTITY(1,1),
	ID_Ciudad 		BIGINT NOT NULL REFERENCES LAS_MEDUSAS_DE_BOB.Ciudad,
	Cantidad_Dias 	INT NOT NULL CHECK(Cantidad_Dias > 0),
	Observaciones 	NVARCHAR(MAX) NOT NULL,
	PRIMARY KEY(Nro_Solicitud, Nro_Detalle)
); 
GO

--Propuesta
CREATE TABLE LAS_MEDUSAS_DE_BOB.Propuesta(
	Nro_Propuesta 		BIGINT PRIMARY KEY, 
	Nro_Solicitud 		BIGINT NOT NULL REFERENCES LAS_MEDUSAS_DE_BOB.Solicitud,
	Fecha_Emision 		DATE NOT NULL,
	Fecha_Fin_Vigencia 	DATE NOT NULL,
	Fecha_Inicio_Viaje 	DATE NOT NULL,
	Fecha_Fin_Viaje 	DATE NOT NULL,
	Subtotal 			DECIMAL(18,2) NOT NULL CHECK(Subtotal > 0),
	Descuento 			DECIMAL(18,2) NOT NULL DEFAULT 0 CHECK(Descuento >= 0),
	Codigo_Estado 		SMALLINT NOT NULL REFERENCES LAS_MEDUSAS_DE_BOB.Estado,
	Importe_Total 		DECIMAL(18,2) NOT NULL CHECK(Importe_Total > 0)
); 
GO

-- Medio_Pago
CREATE TABLE LAS_MEDUSAS_DE_BOB.Medio_Pago(
	ID_Medio_Pago	SMALLINT PRIMARY KEY IDENTITY(1,1),
	Medio_Pago		NVARCHAR(255) NOT NULL
);
GO

--Venta 
CREATE TABLE LAS_MEDUSAS_DE_BOB.Venta(
	Nro_Venta 		BIGINT PRIMARY KEY,
	Cod_Cliente		SMALLINT NOT NULL REFERENCES LAS_MEDUSAS_DE_BOB.Cliente,
	Legajo_Agente 	BIGINT NOT NULL REFERENCES LAS_MEDUSAS_DE_BOB.Agente,
	Fecha 			DATE NOT NULL DEFAULT GETDATE(),
	Codigo_Canal 	SMALLINT NOT NULL REFERENCES LAS_MEDUSAS_DE_BOB.Canal_Venta,
	Subtotal 		DECIMAL(18,2) NOT NULL CHECK(Subtotal > 0),
	Descuento 		DECIMAL(18,2) NOT NULL DEFAULT 0 CHECK(Descuento >= 0),
	Importe_Total 	DECIMAL(18,2) NOT NULL CHECK(Importe_Total > 0),
	ID_Medio_Pago 	SMALLINT NOT NULL REFERENCES LAS_MEDUSAS_DE_BOB.Medio_Pago
);
GO

--Venta Propuesta
CREATE TABLE LAS_MEDUSAS_DE_BOB.Venta_Propuesta(
	Nro_Propuesta 	BIGINT REFERENCES LAS_MEDUSAS_DE_BOB.Propuesta,
	Nro_Venta 		BIGINT REFERENCES LAS_MEDUSAS_DE_BOB.Venta,
	PRIMARY KEY(Nro_Propuesta, Nro_Venta)
); 
GO

--Habitacion Propuesta
CREATE TABLE  LAS_MEDUSAS_DE_BOB.Habitacion_Propuesta(
	Nro_Propuesta 			BIGINT REFERENCES LAS_MEDUSAS_DE_BOB.Propuesta,
	ID_Hospedaje 			BIGINT,
	Nombre_Habitacion 		NVARCHAR(255) NOT NULL,
	Fecha_Ingreso 			DATE NOT NULL,
	Fecha_Egreso 			DATE NOT NULL,
	Cantidad_Habitaciones 	INT NOT NULL CHECK(Cantidad_Habitaciones > 0),
	Subtotal 				DECIMAL(18,2) NOT NULL CHECK(Subtotal > 0),
	Precio 					DECIMAL(18,2) NOT NULL CHECK(Precio > 0),
	PRIMARY KEY(Nro_Propuesta, ID_Hospedaje, Nombre_Habitacion),
	FOREIGN KEY (ID_Hospedaje,Nombre_Habitacion) REFERENCES LAS_MEDUSAS_DE_BOB.Habitacion
	)
GO

--Venta_Habitacion
CREATE TABLE LAS_MEDUSAS_DE_BOB.Venta_Habitacion(
	Cod_Reserva				NVARCHAR(255) PRIMARY KEY,
	Nro_Venta 				BIGINT REFERENCES LAS_MEDUSAS_DE_BOB.Venta,
	ID_Hospedaje 			BIGINT NOT NULL,
	Nombre_Habitacion 		NVARCHAR(255) NOT NULL,
	Fecha_Inicio 			DATE NOT NULL,
	Fecha_Fin 				DATE NOT NULL,
	Cantidad_Habitaciones 	INT NOT NULL CHECK(Cantidad_Habitaciones > 0),
	Subtotal 				DECIMAL(18,2) NOT NULL CHECK(Subtotal > 0),
	Precio_Unitario			DECIMAL(18,2) NOT NULL CHECK(Precio_Unitario > 0),
	FOREIGN KEY (ID_Hospedaje, Nombre_Habitacion) REFERENCES LAS_MEDUSAS_DE_BOB.Habitacion(ID_Hospedaje, Nombre_Habitacion)
);
GO

--Alianza
CREATE TABLE  LAS_MEDUSAS_DE_BOB.Alianza (
	ID_Alianza		SMALLINT IDENTITY(1,1) PRIMARY KEY,
	Nombre_Alianza  NVARCHAR(255) NOT NULL
);
GO

--Aerolinea
CREATE TABLE LAS_MEDUSAS_DE_BOB.Aerolinea (
	Codigo_Aerolinea 	NVARCHAR(255) PRIMARY KEY,
	Nombre 				NVARCHAR(255) NOT NULL,
	ID_Alianza 			SMALLINT NOT NULL REFERENCES LAS_MEDUSAS_DE_BOB.Alianza,
	ID_Pais 			SMALLINT NOT NULL REFERENCES LAS_MEDUSAS_DE_BOB.Pais
);
GO

--Aeropuerto
CREATE TABLE LAS_MEDUSAS_DE_BOB.Aeropuerto(
	Codigo_Aeropuerto 	NVARCHAR(10) PRIMARY KEY,
	Descripcion			NVARCHAR(200) NOT NULL,
	ID_Ciudad 			BIGINT NOT NULL REFERENCES LAS_MEDUSAS_DE_BOB.Ciudad
);
GO

--Vuelo
CREATE TABLE LAS_MEDUSAS_DE_BOB.Vuelo(
	Nro_Vuelo 					BIGINT IDENTITY(1,1) PRIMARY KEY,
	Fecha_Llegada 				DATE NOT NULL DEFAULT GETDATE(),
	Hora_Llegada 				NVARCHAR(50) NOT NULL,
	Fecha_Salida 				DATE NOT NULL DEFAULT GETDATE(),
	Hora_Salida 				NVARCHAR(50) NOT NULL,
	Incluye_Carry 				BIT NOT NULL,
	Incluye_Valija 				BIT NOT NULL,
	Codigo_Aeropuerto_Salida 	NVARCHAR(10) NOT NULL REFERENCES LAS_MEDUSAS_DE_BOB.Aeropuerto,
	Codigo_Aeropuerto_Llegada 	NVARCHAR(10) NOT NULL REFERENCES LAS_MEDUSAS_DE_BOB.Aeropuerto,
	Codigo_Aerolinea 			NVARCHAR(255) NOT NULL REFERENCES LAS_MEDUSAS_DE_BOB.Aerolinea,
	Duracion 					INT NOT NULL CHECK(Duracion > 0),
	Precio 						DECIMAL(18,2) NOT NULL
);
GO

--Venta Vuelo
CREATE TABLE LAS_MEDUSAS_DE_BOB.Venta_Vuelo(
	Cod_Reserva 				NVARCHAR(255) PRIMARY KEY,
	Nro_Venta 					BIGINT REFERENCES LAS_MEDUSAS_DE_BOB.Venta,
	Nro_Vuelo 					BIGINT REFERENCES LAS_MEDUSAS_DE_BOB.Vuelo,
	Cantidad_Pasajes 			INT NOT NULL CHECK(Cantidad_Pasajes > 0),
	Precio_Unitario 			DECIMAL(18,2) NOT NULL CHECK(Precio_Unitario > 0),
	Subtotal					DECIMAL(18,2) NOT NULL CHECK(Subtotal > 0)
)
GO

--Proveedor
CREATE TABLE LAS_MEDUSAS_DE_BOB.Proveedor(
	ID_Proveedor 	SMALLINT IDENTITY(1,1) PRIMARY KEY,
	Nombre 			NVARCHAR(255) NOT NULL,
	Mail 			NVARCHAR(255) NOT NULL,
	Telefono 		NVARCHAR(255) NOT NULL
)
GO

--Excursion
CREATE TABLE  LAS_MEDUSAS_DE_BOB.Excursion(
	ID_Excursion 	BIGINT PRIMARY KEY IDENTITY(1,1),
	Nombre 			NVARCHAR(255) NOT NULL,
	Descripcion 	NVARCHAR(255) NOT NULL,
	Horario 		NVARCHAR(50) NOT NULL,
	Duracion 		INT NOT NULL,
	Precio 			DECIMAL(18,2) NOT NULL CHECK(Precio > 0),
	ID_Proveedor 	SMALLINT NOT NULL REFERENCES LAS_MEDUSAS_DE_BOB.Proveedor
)
GO

--Vuelo_Propuesta
CREATE TABLE LAS_MEDUSAS_DE_BOB.Vuelo_Propuesta(
	Nro_Propuesta 		BIGINT REFERENCES LAS_MEDUSAS_DE_BOB.Propuesta,
	Nro_Vuelo 			BIGINT REFERENCES LAS_MEDUSAS_DE_BOB.Vuelo,
	Cantidad_Pasajes 	INT NOT NULL CHECK(Cantidad_Pasajes > 0),
	Precio_Unitario 	DECIMAL(18,2) NOT NULL CHECK(Precio_Unitario > 0),
	Subtotal 			DECIMAL(18,2) NOT NULL CHECK(Subtotal > 0),
	PRIMARY KEY(Nro_Propuesta, Nro_Vuelo)
)
GO

--Venta Excursion
CREATE TABLE LAS_MEDUSAS_DE_BOB.Venta_Excursion(
	Cod_Reserva 		NVARCHAR(255) PRIMARY KEY,
	Nro_Venta 			BIGINT REFERENCES LAS_MEDUSAS_DE_BOB.Venta,
	ID_Excursion 		BIGINT REFERENCES LAS_MEDUSAS_DE_BOB.Excursion,
	Cantidad_Pasajes 	INT NOT NULL CHECK(Cantidad_Pasajes > 0),
	Precio_Unitario 	DECIMAL (18,2) NOT NULL CHECK(Precio_Unitario > 0),
	Subtotal 			DECIMAL(18,2) NOT NULL CHECK(Subtotal > 0),
	Fecha_Reserva 		DATE NOT NULL DEFAULT GETDATE()
)
GO

--PROVINCIA
CREATE PROCEDURE LAS_MEDUSAS_DE_BOB.migrar_Provincia
AS
BEGIN
    INSERT INTO LAS_MEDUSAS_DE_BOB.Provincia (Nombre_Provincia)
    (SELECT DISTINCT Agencia_Provincia FROM gd_esquema.Maestra) 
    UNION (SELECT DISTINCT Agente_Provincia FROM gd_esquema.Maestra) 
    UNION (SELECT DISTINCT Cliente_Provincia FROM gd_esquema.Maestra)   

END
GO

--LOCALIDAD
CREATE PROCEDURE LAS_MEDUSAS_DE_BOB.migrar_Localidad
AS
BEGIN
    INSERT INTO LAS_MEDUSAS_DE_BOB.Localidad (ID_Provincia, Nombre_Localidad)
    (SELECT 
        P.ID_Provincia, L.Nombre_Localidad 
     FROM
    (
    (SELECT DISTINCT 
        Agencia_Provincia AS Nombre_Provincia, 
        Agencia_Localidad AS Nombre_Localidad
     FROM GD1C2026.gd_esquema.Maestra) 
    UNION 
    (SELECT DISTINCT 
        Agente_Provincia, 
        Agente_Localidad 
     FROM GD1C2026.gd_esquema.Maestra)
    UNION 
    (SELECT DISTINCT  
        Cliente_Provincia, 
        Cliente_Localidad 
     FROM GD1C2026.gd_esquema.Maestra)
     ) L
    JOIN LAS_MEDUSAS_DE_BOB.Provincia p ON (L.Nombre_Provincia = p.nombre_Provincia))
END
GO

-- AGENCIA
CREATE PROCEDURE LAS_MEDUSAS_DE_BOB.migrar_Agencia
AS
BEGIN
    INSERT INTO LAS_MEDUSAS_DE_BOB.Agencia (Nro_Agencia, Direccion, Telefono, Mail, ID_Localidad)
    SELECT DISTINCT Agencia_Nro_Agencia, Agencia_Direccion, Agencia_Telefono, Agencia_Mail, ID_Localidad
    FROM gd_esquema.Maestra JOIN (LAS_MEDUSAS_DE_BOB.Localidad L JOIN LAS_MEDUSAS_DE_BOB.Provincia P ON (L.ID_Provincia = P.ID_Provincia)) 
                            ON ( Nombre_Provincia = Agencia_Provincia AND Nombre_Localidad = Agencia_Localidad)

END
GO

-- AGENTE
CREATE PROCEDURE LAS_MEDUSAS_DE_BOB.migrar_Agente
AS
BEGIN
    INSERT INTO LAS_MEDUSAS_DE_BOB.Agente (Legajo_Agente, Nombre, Apellido, DNI_Agente, Fecha_Nacimiento, Telefono, Mail, Direccion, ID_Localidad, Nro_Agencia)
    SELECT DISTINCT
        Agente_Legajo, Agente_Nombre, Agente_Apellido, Agente_Dni, Agente_Fecha_Nac, Agente_Telefono, Agente_Mail, Agente_Direccion, ID_Localidad, Agencia_Nro_Agencia
    FROM gd_esquema.Maestra JOIN (LAS_MEDUSAS_DE_BOB.Localidad L JOIN LAS_MEDUSAS_DE_BOB.Provincia P ON (L.ID_Provincia = P.ID_Provincia)) ON (Agente_Provincia=Nombre_Provincia AND Agente_Localidad=Nombre_Localidad)
END
GO

--CLIENTE
CREATE PROCEDURE LAS_MEDUSAS_DE_BOB.migrar_Cliente
AS
BEGIN
    INSERT INTO LAS_MEDUSAS_DE_BOB.Cliente (DNI_Cliente, Nombre, Apellido, Telefono, Mail, Direccion, ID_Localidad, Fecha_Nacimiento)
    SELECT DISTINCT Cliente_Dni, Cliente_Nombre, Cliente_Apellido, Cliente_Tel, Cliente_Mail, Cliente_Direccion, ID_Localidad, Cliente_Fecha_Nac
    FROM gd_esquema.Maestra JOIN (LAS_MEDUSAS_DE_BOB.Localidad L JOIN LAS_MEDUSAS_DE_BOB.Provincia P ON (L.ID_Provincia = P.ID_Provincia)) ON (Cliente_Provincia=Nombre_Provincia AND Cliente_Localidad=Nombre_Localidad)
END
GO

-- ASPECTO
CREATE PROCEDURE LAS_MEDUSAS_DE_BOB.migrar_Aspecto
AS
BEGIN
    INSERT INTO LAS_MEDUSAS_DE_BOB.Aspecto (Nombre_Aspecto)
    SELECT DISTINCT Aspecto_Aspecto FROM gd_esquema.Maestra WHERE Aspecto_Aspecto IS NOT NULL
END
GO

--ENCUESTA
CREATE PROCEDURE LAS_MEDUSAS_DE_BOB.migrar_Encuesta
AS
BEGIN
    INSERT INTO LAS_MEDUSAS_DE_BOB.Encuesta (Codigo_Encuesta, Cod_Cliente, Legajo_Agente, Fecha_Encuesta, Encuesta_Comentario)
    SELECT DISTINCT  Encuesta_Codigo_Encuesta, Cod_Cliente, Agente_Legajo, Encuesta_Fecha_Encuesta, Encuesta_Comentarios
    FROM gd_esquema.Maestra JOIN LAS_MEDUSAS_DE_BOB.Cliente ON (Cliente_Dni = DNI_Cliente AND Cliente_Nombre = Nombre AND Cliente_Apellido = Apellido)
    WHERE Encuesta_Codigo_Encuesta IS NOT NULL
END
GO

--ASPECTO ENCUESTA
CREATE PROCEDURE LAS_MEDUSAS_DE_BOB.migrar_Aspecto_Encuesta
AS
BEGIN
    INSERT INTO LAS_MEDUSAS_DE_BOB.Aspecto_Encuesta (ID_Aspecto, Codigo_Encuesta, Aspecto_Puntaje)
    SELECT DISTINCT ID_Aspecto, Encuesta_Codigo_Encuesta, Detalle_Encuesta_Puntaje 
    FROM gd_esquema.Maestra JOIN LAS_MEDUSAS_DE_BOB.Aspecto ON (Nombre_Aspecto = Aspecto_Aspecto)
END
GO

-- CANAL_VENTA
CREATE PROCEDURE LAS_MEDUSAS_DE_BOB.migrar_Canal_Venta
AS
BEGIN
    INSERT INTO LAS_MEDUSAS_DE_BOB.Canal_Venta (Nombre_Canal)
    SELECT DISTINCT Venta_Canal_Venta FROM gd_esquema.Maestra WHERE Venta_Canal_Venta IS NOT NULL
END
GO

-- PAIS
CREATE PROCEDURE LAS_MEDUSAS_DE_BOB.migrar_Pais
AS
BEGIN
    INSERT INTO LAS_MEDUSAS_DE_BOB.Pais (Nombre_Pais)
    (SELECT DISTINCT Aerolinea_Pais FROM gd_esquema.Maestra WHERE Aerolinea_Pais IS NOT NULL)
    UNION
    (SELECT DISTINCT Aeropuerto_Llegada_Pais FROM gd_esquema.Maestra WHERE Aeropuerto_Llegada_Pais IS NOT NULL)
    UNION
    (SELECT DISTINCT Aeropuerto_Salida_Pais FROM gd_esquema.Maestra WHERE Aeropuerto_Salida_Pais IS NOT NULL)
    UNION
    (SELECT DISTINCT Hospedaje_Pais FROM gd_esquema.Maestra WHERE Hospedaje_Pais IS NOT NULL)
END
GO

-- ESTADO 
CREATE PROCEDURE LAS_MEDUSAS_DE_BOB.migrar_Estado
AS
BEGIN
    INSERT INTO LAS_MEDUSAS_DE_BOB.Estado (Estado)
    SELECT DISTINCT Propuesta_Estado FROM gd_esquema.Maestra WHERE Propuesta_Estado IS NOT NULL
END
GO

-- CIUDAD
CREATE PROCEDURE LAS_MEDUSAS_DE_BOB.migrar_Ciudad
AS
BEGIN
    INSERT INTO LAS_MEDUSAS_DE_BOB.Ciudad (Nombre_Ciudad, ID_Pais)
    (SELECT Nombre_Ciudad, ID_Pais
    FROM
    (
    (SELECT DISTINCT
        Aeropuerto_Llegada_Ciudad AS Nombre_Ciudad,
        Aeropuerto_Llegada_Pais AS Nombre_Pais
    FROM gd_esquema.Maestra WHERE  Aeropuerto_Llegada_Pais IS NOT NULL)
    UNION
    (SELECT DISTINCT
        Aeropuerto_Salida_Ciudad AS Nombre_Ciudad,
        Aeropuerto_Salida_Pais AS Nombre_Pais
    FROM gd_esquema.Maestra WHERE  Aeropuerto_Salida_Pais IS NOT NULL)
    UNION
    (SELECT DISTINCT
        Hospedaje_Ciudad AS Nombre_Ciudad,
        Hospedaje_Pais AS Nombre_Pais
    FROM gd_esquema.Maestra WHERE Hospedaje_Pais IS NOT NULL)
    ) C
    JOIN LAS_MEDUSAS_DE_BOB.Pais P ON C.Nombre_Pais=P.Nombre_Pais)
END
GO

-- HOSPEDAJE

CREATE PROCEDURE LAS_MEDUSAS_DE_BOB.migrar_Hospedaje
AS
BEGIN
	INSERT INTO LAS_MEDUSAS_DE_BOB.Hospedaje (ID_Ciudad, Nombre, Direccion, Horario_Check_In, Horario_Check_Out, Incluye_Desayuno)
    SELECT DISTINCT C.ID_Ciudad, Hospedaje_Nombre, Hospedaje_Direccion, Hospedaje_Check_In, Hospedaje_Check_Out, Hospedaje_Incluye_Desayuno
	FROM gd_esquema.Maestra 
	JOIN LAS_MEDUSAS_DE_BOB.Ciudad C ON C.Nombre_Ciudad=Hospedaje_Ciudad
	WHERE Hospedaje_Nombre IS NOT NULL
	
END
GO

-- HABITACION

CREATE PROCEDURE  LAS_MEDUSAS_DE_BOB.migrar_Habitacion
AS
BEGIN
    INSERT INTO LAS_MEDUSAS_DE_BOB.Habitacion (ID_Hospedaje, Nombre_Habitacion, Descripcion, Precio_Noche)
	SELECT DISTINCT H.ID_Hospedaje, Habitacion_Nombre, Habitacion_Descripcion, Habitacion_Precio_Noche
	FROM gd_esquema.Maestra 
	JOIN LAS_MEDUSAS_DE_BOB.Hospedaje H ON Hospedaje_Nombre=H.Nombre
	WHERE Hospedaje_Nombre IS NOT NULL
END
GO

-- SOLICITUD

CREATE PROCEDURE LAS_MEDUSAS_DE_BOB.migrar_Solicitud
AS
BEGIN
    INSERT INTO LAS_MEDUSAS_DE_BOB.Solicitud (Nro_Solicitud, Cod_Cliente, Legajo_Agente, Fecha_Solicitud, Fecha_Inicio_Tentativa, Fecha_Fin_Tentativa, Cantidad_pasajeros, Presupuesto_Estimado, Observaciones)
    SELECT DISTINCT Solicitud_Nro_Solicitud, C.Cod_Cliente, Agente_Legajo, Solicitud_Fecha_Solicitud, Solicitud_Fecha_Inicio_Tentativa, Solicitud_Fecha_Fin_Tentativa,
	Solicitud_Cant_Pax, Solicitud_Presupuesto_Estimado, Solicitud_Observaciones
    FROM gd_esquema.Maestra 
    JOIN LAS_MEDUSAS_DE_BOB.Cliente C ON C.DNI_Cliente=Cliente_Dni AND C.Nombre=Cliente_Nombre AND C.Apellido=Cliente_Apellido
    WHERE Solicitud_Nro_Solicitud IS NOT NULL 

END
GO

-- DETALLE SOLICITUD
CREATE PROCEDURE LAS_MEDUSAS_DE_BOB.migrar_Detalle_Solicitud
AS
BEGIN
    INSERT INTO LAS_MEDUSAS_DE_BOB.Detalle_Solicitud (Nro_Solicitud, ID_Ciudad, Cantidad_Dias, Observaciones)
    SELECT Solicitud_Nro_Solicitud, ID_Ciudad, Detalle_Solicitud_Cant_Dias_Aprox, Detalle_Solicitud_Observaciones
    FROM gd_esquema.Maestra JOIN LAS_MEDUSAS_DE_BOB.Ciudad ON (Detalle_Solicitud_Ciudad = Nombre_Ciudad)
    WHERE Solicitud_Nro_Solicitud IS NOT NULL
END
GO

--PROVEEDOR
CREATE PROCEDURE LAS_MEDUSAS_DE_BOB.migrar_Proveedor
AS
BEGIN
    INSERT INTO LAS_MEDUSAS_DE_BOB.Proveedor (Nombre, Mail, Telefono)
    SELECT DISTINCT Proveedor_Nombre, Proveedor_Mail, Proveedor_Telefono
    FROM gd_esquema.Maestra
    WHERE Proveedor_Nombre IS NOT NULL
END
GO

--EXCURSION
CREATE PROCEDURE LAS_MEDUSAS_DE_BOB.migrar_Excursion
AS
BEGIN
    INSERT INTO LAS_MEDUSAS_DE_BOB.Excursion (Nombre, Descripcion, Horario, Duracion, Precio, ID_Proveedor)
    SELECT DISTINCT Excursion_Nombre, Excursion_Descripcion, Excursion_Horario, Excursion_Duracion, Excursion_Precio, ID_Proveedor
    FROM gd_esquema.Maestra m JOIN LAS_MEDUSAS_DE_BOB.Proveedor p ON (m.Proveedor_Nombre = p.Nombre)
END
GO

-- ALIANZA
CREATE PROCEDURE LAS_MEDUSAS_DE_BOB.migrar_Alianza
AS
BEGIN
    INSERT INTO LAS_MEDUSAS_DE_BOB.Alianza (Nombre_Alianza)
    SELECT DISTINCT Aerolinea_Alianza 
    FROM gd_esquema.Maestra 
    WHERE Aerolinea_Alianza IS NOT NULL
END
GO

-- AEROLINEA
CREATE PROCEDURE LAS_MEDUSAS_DE_BOB.migrar_Aerolinea
AS
BEGIN
INSERT INTO LAS_MEDUSAS_DE_BOB.Aerolinea (Codigo_Aerolinea, Nombre, ID_Alianza, ID_Pais)
	SELECT DISTINCT
		Aerolinea_Codigo,
		Aerolinea_Nombre,
		A.ID_Alianza,
		P.ID_Pais
	FROM gd_esquema.Maestra
	JOIN LAS_MEDUSAS_DE_BOB.Pais P ON P.Nombre_Pais = Aerolinea_Pais
    JOIN LAS_MEDUSAS_DE_BOB.Alianza A ON A.Nombre_Alianza = Aerolinea_Alianza
	WHERE Aerolinea_Nombre IS NOT NULL 
END
GO

-- AEROPUERTO
CREATE PROCEDURE LAS_MEDUSAS_DE_BOB.migrar_Aeropuerto
AS
BEGIN
INSERT INTO LAS_MEDUSAS_DE_BOB.Aeropuerto (Codigo_Aeropuerto, Descripcion, ID_Ciudad)
(
(SELECT DISTINCT
	Aeropuerto_Llegada_Codigo,
	Aeropuerto_Llegada_Descripcion,
	C.ID_Ciudad
FROM gd_esquema.Maestra
JOIN LAS_MEDUSAS_DE_BOB.Ciudad C ON Aeropuerto_Llegada_Ciudad=C.Nombre_Ciudad
WHERE Aeropuerto_Llegada_Codigo IS NOT NULL)

UNION

(SELECT DISTINCT
	Aeropuerto_Salida_Codigo,
	Aeropuerto_Salida_Descripcion,
	C.ID_Ciudad
FROM gd_esquema.Maestra
JOIN LAS_MEDUSAS_DE_BOB.Ciudad C ON Aeropuerto_Salida_Ciudad=C.Nombre_Ciudad
WHERE Aeropuerto_Salida_Codigo IS NOT NULL)
)
END
GO

-- MEDIO_PAGO
CREATE PROCEDURE LAS_MEDUSAS_DE_BOB.migrar_Medio_Pago
AS
BEGIN
    INSERT INTO LAS_MEDUSAS_DE_BOB.Medio_Pago (Medio_Pago)
    SELECT DISTINCT Venta_Medio_Pago 
    FROM gd_esquema.Maestra 
    WHERE Venta_Medio_Pago IS NOT NULL
END
GO

-- VENTA
CREATE PROCEDURE LAS_MEDUSAS_DE_BOB.migrar_Venta
AS
BEGIN
    INSERT INTO LAS_MEDUSAS_DE_BOB.Venta (Nro_Venta, Cod_Cliente, Legajo_Agente, Fecha, Codigo_Canal, Subtotal, Descuento, Importe_Total, ID_Medio_Pago)
    SELECT DISTINCT Venta_Nro_Venta, Cod_Cliente, Agente_Legajo, Venta_Fecha_Venta, Codigo_Canal, Venta_Subtotal, Venta_Descuento, Venta_Importe_Total, MP.ID_Medio_Pago
    FROM gd_esquema.Maestra
    JOIN LAS_MEDUSAS_DE_BOB.Cliente C ON (Cliente_Dni = C.DNI_Cliente AND Cliente_Nombre = C.Nombre AND Cliente_Apellido = C.Apellido)
    JOIN LAS_MEDUSAS_DE_BOB.Canal_Venta CV ON (Venta_Canal_Venta = CV.Nombre_Canal)
    JOIN LAS_MEDUSAS_DE_BOB.Medio_Pago MP ON (Venta_Medio_Pago = MP.Medio_Pago)
    WHERE Venta_Nro_Venta IS NOT NULL
END
GO

-- PROPUESTA

CREATE PROCEDURE LAS_MEDUSAS_DE_BOB.migrar_Propuesta
AS
BEGIN
    INSERT INTO LAS_MEDUSAS_DE_BOB.Propuesta(Nro_Propuesta, Nro_Solicitud, Fecha_Emision, Fecha_Fin_Vigencia, Fecha_Inicio_Viaje, Fecha_Fin_Viaje, Subtotal, Descuento, Codigo_Estado, Importe_Total)
    SELECT DISTINCT Propuesta_Nro_Propuesta, Solicitud_Nro_Solicitud, Propuesta_Fecha_Emision, Propuesta_Vigencia_Hasta, Propuesta_Fecha_Desde, Propuesta_Fecha_Hasta, Propuesta_Subtotal, Propuesta_Descuento, E.Codigo_Estado, 	Propuesta_Importe_Total
    FROM gd_esquema.Maestra
    JOIN LAS_MEDUSAS_DE_BOB.Estado E ON E.Estado = Propuesta_Estado
    WHERE Propuesta_Nro_Propuesta IS NOT NULL;
END
GO

-- VENTA EXCURSION
CREATE PROCEDURE LAS_MEDUSAS_DE_BOB.migrar_Venta_Excursion
AS
BEGIN
INSERT INTO LAS_MEDUSAS_DE_BOB.Venta_Excursion(Cod_Reserva, Nro_Venta, ID_Excursion, Cantidad_Pasajes, Precio_Unitario, Subtotal, Fecha_Reserva)
SELECT DISTINCT
    Detalle_Venta_Excursion_Cod_Reserva,
	Venta_Nro_Venta,
	E.ID_Excursion,
	Detalle_Venta_Excursion_Cant,
	Detalle_Venta_Excursion_Precio_Unitario,
	Detalle_Venta_Excursion_Subtotal,
	Detalle_Venta_Excursion_Fecha_Reserva
    FROM gd_esquema.Maestra
        JOIN LAS_MEDUSAS_DE_BOB.Excursion E ON E.Nombre=Excursion_Nombre
    WHERE Detalle_Venta_Excursion_Cod_Reserva IS NOT NULL
END
GO

-- VENTA HABITACION
CREATE PROCEDURE LAS_MEDUSAS_DE_BOB.migrar_Venta_Habitacion
AS
BEGIN
    INSERT INTO LAS_MEDUSAS_DE_BOB.Venta_Habitacion (Cod_Reserva, Nro_Venta, ID_Hospedaje, Nombre_Habitacion, Fecha_Inicio, Fecha_Fin, Cantidad_Habitaciones, Subtotal, Precio_Unitario)
    SELECT Detalle_Venta_Hospedaje_Cod_Reserva, Venta_Nro_Venta, ho.ID_Hospedaje, Nombre_Habitacion, Detalle_Venta_Hospedaje_Fecha_Desde, Detalle_Venta_Hospedaje_Fecha_Hasta, 
    Detalle_Venta_Hospedaje_Cantidad, Detalle_Venta_Hospedaje_Subtotal, Detalle_Venta_Hospedaje_Precio_Unitario
    FROM gd_esquema.Maestra
    JOIN (LAS_MEDUSAS_DE_BOB.Habitacion ha JOIN LAS_MEDUSAS_DE_BOB.Hospedaje ho ON (ha.ID_Hospedaje = ho.ID_Hospedaje)) ON (Nombre_Habitacion = Habitacion_Nombre AND Nombre = Hospedaje_Nombre)
    WHERE Detalle_Venta_Hospedaje_Cod_Reserva IS NOT NULL
END
GO

-- HABITACION PROPUESTA
CREATE PROCEDURE LAS_MEDUSAS_DE_BOB.migrar_Habitacion_Propuesta
AS
BEGIN
INSERT INTO LAS_MEDUSAS_DE_BOB.Habitacion_Propuesta (Nro_Propuesta, ID_Hospedaje, Nombre_Habitacion, Fecha_Ingreso, Fecha_Egreso, Cantidad_Habitaciones, Subtotal, Precio)
SELECT DISTINCT
	Propuesta_Nro_Propuesta,
	ho.ID_Hospedaje,
	Habitacion_Nombre,
	Detalle_Propuesta_Hospedaje_Fecha_Desde,
	Detalle_Propuesta_Hospedaje_Fecha_Hasta,
	Detalle_Propuesta_Hospedaje_Cant,
	Detalle_Propuesta_Hospedaje_Subtotal,
	Detalle_Propuesta_Hospedaje_Precio
FROM gd_esquema.Maestra
JOIN (LAS_MEDUSAS_DE_BOB.Habitacion ha JOIN LAS_MEDUSAS_DE_BOB.Hospedaje ho ON (ha.ID_Hospedaje = ho.ID_Hospedaje)) ON (Nombre_Habitacion = Habitacion_Nombre AND Nombre = Hospedaje_Nombre)
WHERE Propuesta_Nro_Propuesta IS NOT NULL AND Habitacion_Nombre IS NOT NULL AND Detalle_Propuesta_Hospedaje_Precio IS NOT NULL
END
GO

-- VUELO
CREATE PROCEDURE LAS_MEDUSAS_DE_BOB.migrar_Vuelo
AS
BEGIN
    INSERT INTO LAS_MEDUSAS_DE_BOB.Vuelo(Fecha_Llegada, Hora_Llegada, Fecha_Salida, Hora_Salida, Incluye_Carry, Incluye_Valija, Codigo_Aeropuerto_Salida, 
    Codigo_Aeropuerto_Llegada, Codigo_Aerolinea, Duracion, Precio)
    SELECT DISTINCT Vuelo_Fecha_Llegada, Vuelo_Horario_Llegada, Vuelo_Fecha_Salida, Vuelo_Horario_Salida, Vuelo_Incluye_Carry, Vuelo_Incluye_Valija, S.Codigo_Aeropuerto,
	L.Codigo_Aeropuerto, A.Codigo_Aerolinea, Vuelo_Duracion, Vuelo_Precio
	FROM gd_esquema.Maestra
	JOIN LAS_MEDUSAS_DE_BOB.Aerolinea A ON A.Codigo_Aerolinea=Aerolinea_Codigo
	JOIN LAS_MEDUSAS_DE_BOB.Aeropuerto L ON L.Codigo_Aeropuerto=Aeropuerto_Llegada_Codigo
	JOIN LAS_MEDUSAS_DE_BOB.Aeropuerto S ON S.Codigo_Aeropuerto=Aeropuerto_Salida_Codigo
END
GO

-- VENTA_VUELO
CREATE PROCEDURE LAS_MEDUSAS_DE_BOB.migrar_Venta_Vuelo
AS
BEGIN
    INSERT INTO LAS_MEDUSAS_DE_BOB.Venta_Vuelo (Cod_Reserva, Nro_Venta, Nro_Vuelo, Cantidad_Pasajes, Subtotal, Precio_Unitario)
    SELECT Detalle_Venta_Vuelo_Cod_Reserva, Venta_Nro_Venta, Nro_Vuelo, Detalle_Venta_Vuelo_Cantidad_Pasajes, Detalle_Venta_Vuelo_Subtotal, Detalle_Venta_Vuelo_Precio_Unitario
    FROM gd_esquema.Maestra JOIN LAS_MEDUSAS_DE_BOB.Vuelo ON (Aeropuerto_Llegada_Codigo = Codigo_Aeropuerto_Llegada AND Aeropuerto_Salida_Codigo = Codigo_Aeropuerto_Salida AND 
    Fecha_Llegada = Vuelo_Fecha_Llegada AND Hora_Llegada = Vuelo_Horario_Llegada AND Fecha_Salida = Vuelo_Fecha_Salida AND Hora_Salida = Vuelo_Horario_Salida AND Aerolinea_Codigo = Codigo_Aerolinea)
    WHERE Venta_Nro_Venta IS NOT NULL
END
GO

-- VUELO PROPUESTA
CREATE PROCEDURE LAS_MEDUSAS_DE_BOB.migrar_Vuelo_Propuesta
AS
BEGIN
    INSERT INTO LAS_MEDUSAS_DE_BOB.Vuelo_Propuesta (Nro_Propuesta, Nro_Vuelo, Cantidad_Pasajes, Precio_Unitario, Subtotal)
    SELECT Propuesta_Nro_Propuesta, Nro_Vuelo, Detalle_Propuesta_Vuelo_Cant_Pasajes, Detalle_Propuesta_Vuelo_Precio, Detalle_Propuesta_Vuelo_Subtotal
    FROM gd_esquema.Maestra JOIN LAS_MEDUSAS_DE_BOB.Vuelo ON (Aeropuerto_Llegada_Codigo = Codigo_Aeropuerto_Llegada AND Aeropuerto_Salida_Codigo = Codigo_Aeropuerto_Salida AND 
    Fecha_Llegada = Vuelo_Fecha_Llegada AND Hora_Llegada = Vuelo_Horario_Llegada AND Fecha_Salida = Vuelo_Fecha_Salida AND Hora_Salida = Vuelo_Horario_Salida AND Aerolinea_Codigo = Codigo_Aerolinea)
    WHERE Propuesta_Nro_Propuesta IS NOT NULL AND Detalle_Propuesta_Vuelo_Cant_Pasajes IS NOT NULL
END
GO

-- VENTA PROPUESTA
CREATE PROCEDURE LAS_MEDUSAS_DE_BOB.migrar_Venta_Propuesta
AS
BEGIN
    INSERT INTO LAS_MEDUSAS_DE_BOB.Venta_Propuesta (Nro_Venta, Nro_Propuesta)
    SELECT DISTINCT Venta_Nro_Venta, Propuesta_Nro_Propuesta
    FROM gd_esquema.Maestra 
    WHERE Venta_Nro_Venta IS NOT NULL AND Propuesta_Nro_Propuesta IS NOT NULL
END
GO

-- INDICES
CREATE INDEX ix_fec_nac ON LAS_MEDUSAS_DE_BOB.Cliente (Fecha_Nacimiento)
CREATE INDEX ix_fec_nac ON LAS_MEDUSAS_DE_BOB.Agente (Fecha_Nacimiento)
CREATE INDEX ix_fechas ON LAS_MEDUSAS_DE_BOB.Solicitud (Fecha_Solicitud, Fecha_Inicio_Tentativa)
CREATE INDEX ix_presupuesto ON LAS_MEDUSAS_DE_BOB.Solicitud (Presupuesto_Estimado)
CREATE INDEX ix_presupuesto ON LAS_MEDUSAS_DE_BOB.Propuesta (Importe_Total)
CREATE INDEX ix_cliente_fecha ON LAS_MEDUSAS_DE_BOB.Venta (Cod_Cliente, Fecha)
CREATE INDEX ix_solicitud ON LAS_MEDUSAS_DE_BOB.Propuesta (Nro_Solicitud)
CREATE INDEX ix_legajo ON  LAS_MEDUSAS_DE_BOB.Encuesta (Legajo_Agente)
CREATE INDEX ix_cod_cliente ON  LAS_MEDUSAS_DE_BOB.Encuesta (Cod_Cliente)

-- Intermedias
CREATE INDEX ix_nro_venta ON LAS_MEDUSAS_DE_BOB.Venta_Vuelo (Nro_Venta)
CREATE INDEX ix_nro_vuelo ON LAS_MEDUSAS_DE_BOB.Venta_Vuelo (Nro_Vuelo)
CREATE INDEX ix_nro_venta ON LAS_MEDUSAS_DE_BOB.Venta_Excursion (Nro_Venta)
CREATE INDEX ix_id_excursion ON LAS_MEDUSAS_DE_BOB.Venta_Excursion (ID_Excursion)
CREATE INDEX ix_hospedaje ON LAS_MEDUSAS_DE_BOB.Venta_Habitacion (ID_Hospedaje, Nombre_Habitacion)
CREATE INDEX ix_nro_venta ON LAS_MEDUSAS_DE_BOB.Venta_Habitacion (Nro_Venta)
CREATE INDEX ix_nro_propuesta ON LAS_MEDUSAS_DE_BOB.Vuelo_Propuesta (Nro_Propuesta)
CREATE INDEX ix_nro_vuelo ON LAS_MEDUSAS_DE_BOB.Vuelo_Propuesta (Nro_Vuelo)
CREATE INDEX ix_hospedaje ON LAS_MEDUSAS_DE_BOB.Habitacion_Propuesta (ID_Hospedaje, Nombre_Habitacion)
CREATE INDEX ix_id_hospedaje ON LAS_MEDUSAS_DE_BOB.Habitacion_Propuesta (Nro_Propuesta)
CREATE INDEX ix_nro_venta ON LAS_MEDUSAS_DE_BOB.Venta_Propuesta (Nro_Venta)
CREATE INDEX ix_nro_propuesta ON LAS_MEDUSAS_DE_BOB.Venta_Propuesta (Nro_Propuesta)


-- EJECUCIONES
GO

EXECUTE LAS_MEDUSAS_DE_BOB.migrar_Provincia
EXECUTE LAS_MEDUSAS_DE_BOB.migrar_Localidad
EXECUTE LAS_MEDUSAS_DE_BOB.migrar_Agencia
EXECUTE LAS_MEDUSAS_DE_BOB.migrar_Agente
EXECUTE LAS_MEDUSAS_DE_BOB.migrar_Cliente

EXECUTE LAS_MEDUSAS_DE_BOB.migrar_Aspecto
EXECUTE LAS_MEDUSAS_DE_BOB.migrar_Encuesta
EXECUTE LAS_MEDUSAS_DE_BOB.migrar_Aspecto_Encuesta
EXECUTE LAS_MEDUSAS_DE_BOB.migrar_Canal_Venta
EXECUTE LAS_MEDUSAS_DE_BOB.migrar_Pais

EXECUTE LAS_MEDUSAS_DE_BOB.migrar_Estado
EXECUTE LAS_MEDUSAS_DE_BOB.migrar_Ciudad
EXECUTE LAS_MEDUSAS_DE_BOB.migrar_Hospedaje
EXECUTE LAS_MEDUSAS_DE_BOB.migrar_Habitacion
EXECUTE LAS_MEDUSAS_DE_BOB.migrar_Solicitud

EXECUTE LAS_MEDUSAS_DE_BOB.migrar_Detalle_Solicitud
EXECUTE LAS_MEDUSAS_DE_BOB.migrar_Proveedor
EXECUTE LAS_MEDUSAS_DE_BOB.migrar_Excursion
EXECUTE LAS_MEDUSAS_DE_BOB.migrar_Alianza
EXECUTE LAS_MEDUSAS_DE_BOB.migrar_Aerolinea

EXECUTE LAS_MEDUSAS_DE_BOB.migrar_Aeropuerto
EXECUTE LAS_MEDUSAS_DE_BOB.migrar_Medio_Pago
EXECUTE LAS_MEDUSAS_DE_BOB.migrar_Venta
EXECUTE LAS_MEDUSAS_DE_BOB.migrar_Propuesta
EXECUTE LAS_MEDUSAS_DE_BOB.migrar_Venta_Excursion

EXECUTE LAS_MEDUSAS_DE_BOB.migrar_Venta_Habitacion
EXECUTE LAS_MEDUSAS_DE_BOB.migrar_Habitacion_Propuesta
EXECUTE LAS_MEDUSAS_DE_BOB.migrar_Vuelo
EXECUTE LAS_MEDUSAS_DE_BOB.migrar_Venta_Vuelo
EXECUTE LAS_MEDUSAS_DE_BOB.migrar_Vuelo_Propuesta
EXECUTE LAS_MEDUSAS_DE_BOB.migrar_Venta_Propuesta

GO

-- ELIMINAR PROCEDURES
DROP PROCEDURE LAS_MEDUSAS_DE_BOB.migrar_Provincia
DROP PROCEDURE LAS_MEDUSAS_DE_BOB.migrar_Localidad
DROP PROCEDURE LAS_MEDUSAS_DE_BOB.migrar_Agencia
DROP PROCEDURE LAS_MEDUSAS_DE_BOB.migrar_Agente
DROP PROCEDURE LAS_MEDUSAS_DE_BOB.migrar_Cliente

DROP PROCEDURE LAS_MEDUSAS_DE_BOB.migrar_Aspecto
DROP PROCEDURE LAS_MEDUSAS_DE_BOB.migrar_Encuesta
DROP PROCEDURE LAS_MEDUSAS_DE_BOB.migrar_Aspecto_Encuesta
DROP PROCEDURE LAS_MEDUSAS_DE_BOB.migrar_Canal_Venta
DROP PROCEDURE LAS_MEDUSAS_DE_BOB.migrar_Pais

DROP PROCEDURE LAS_MEDUSAS_DE_BOB.migrar_Estado
DROP PROCEDURE LAS_MEDUSAS_DE_BOB.migrar_Ciudad
DROP PROCEDURE LAS_MEDUSAS_DE_BOB.migrar_Hospedaje
DROP PROCEDURE LAS_MEDUSAS_DE_BOB.migrar_Habitacion
DROP PROCEDURE LAS_MEDUSAS_DE_BOB.migrar_Solicitud

DROP PROCEDURE LAS_MEDUSAS_DE_BOB.migrar_Detalle_Solicitud
DROP PROCEDURE LAS_MEDUSAS_DE_BOB.migrar_Proveedor
DROP PROCEDURE LAS_MEDUSAS_DE_BOB.migrar_Excursion
DROP PROCEDURE LAS_MEDUSAS_DE_BOB.migrar_Alianza
DROP PROCEDURE LAS_MEDUSAS_DE_BOB.migrar_Aerolinea

DROP PROCEDURE LAS_MEDUSAS_DE_BOB.migrar_Aeropuerto
DROP PROCEDURE LAS_MEDUSAS_DE_BOB.migrar_Medio_Pago
DROP PROCEDURE LAS_MEDUSAS_DE_BOB.migrar_Venta
DROP PROCEDURE LAS_MEDUSAS_DE_BOB.migrar_Propuesta
DROP PROCEDURE LAS_MEDUSAS_DE_BOB.migrar_Venta_Excursion

DROP PROCEDURE LAS_MEDUSAS_DE_BOB.migrar_Venta_Habitacion
DROP PROCEDURE LAS_MEDUSAS_DE_BOB.migrar_Habitacion_Propuesta
DROP PROCEDURE LAS_MEDUSAS_DE_BOB.migrar_Vuelo
DROP PROCEDURE LAS_MEDUSAS_DE_BOB.migrar_Venta_Vuelo
DROP PROCEDURE LAS_MEDUSAS_DE_BOB.migrar_Vuelo_Propuesta
DROP PROCEDURE LAS_MEDUSAS_DE_BOB.migrar_Venta_Propuesta