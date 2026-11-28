USE GD1C2026
GO

--TABLAS DE DIMENSIONES

CREATE TABLE LAS_MEDUSAS_DE_BOB.BI_Tiempo(
	ID_Tiempo		BIGINT PRIMARY KEY IDENTITY(1,1),
	Anio			INT NOT NULL,
	Cuatrimestre	SMALLINT NOT NULL,
	Mes				SMALLINT NOT NULL
);
GO

CREATE TABLE LAS_MEDUSAS_DE_BOB.BI_Estado(
	ID_Estado		SMALLINT PRIMARY KEY IDENTITY(1,1),
	Nombre_Estado	NVARCHAR(255) NOT NULL
);
GO

CREATE TABLE LAS_MEDUSAS_DE_BOB.BI_Rango_Etario_Cliente(
	ID_Rango_Etario_Cliente BIGINT PRIMARY KEY IDENTITY(1,1),
	Descripcion NVARCHAR(50) NOT NULL,
	Edad_Desde SMALLINT,
	Edad_Hasta SMALLINT
);
GO

CREATE TABLE LAS_MEDUSAS_DE_BOB.BI_Rango_Etario_Agente(
	ID_Rango_Etario_Agente BIGINT PRIMARY KEY IDENTITY(1,1),
	Descripcion NVARCHAR(50) NOT NULL,
	Edad_Desde SMALLINT,
	Edad_Hasta SMALLINT
);
GO

CREATE TABLE LAS_MEDUSAS_DE_BOB.BI_Canal_Venta(
	ID_Canal BIGINT PRIMARY KEY IDENTITY(1,1),
	Nombre_Canal NVARCHAR(255) NOT NULL
);
GO

CREATE TABLE LAS_MEDUSAS_DE_BOB.BI_Aspecto(
	ID_Aspecto SMALLINT PRIMARY KEY IDENTITY(1,1),
	Descripcion NVARCHAR(255) NOT NULL
)
GO

CREATE TABLE LAS_MEDUSAS_DE_BOB.BI_Temporada(
	ID_Temporada SMALLINT PRIMARY KEY IDENTITY(1,1),
	Nombre_Temporada NVARCHAR(10) NOT NULL,
	Mes_Desde SMALLINT NOT NULL,
	Mes_Hasta SMALLINT NOT NULL
);
GO

CREATE TABLE LAS_MEDUSAS_DE_BOB.BI_Tipo_Servicio(
	ID_Tipo_Servicio SMALLINT PRIMARY KEY IDENTITY(1,1),
	Descripcion NVARCHAR(50)	NOT NULL
);
GO

--TABLAS HECHOS

CREATE TABLE LAS_MEDUSAS_DE_BOB.BI_Venta(
	ID_Rango_Etario_Cliente 	 BIGINT REFERENCES LAS_MEDUSAS_DE_BOB.BI_Rango_Etario_Cliente,
	ID_Rango_Etario_Agente  	 BIGINT REFERENCES LAS_MEDUSAS_DE_BOB.BI_Rango_Etario_Agente,
	ID_Tiempo 					 BIGINT REFERENCES LAS_MEDUSAS_DE_BOB.BI_Tiempo,
	ID_Temporada 				 SMALLINT REFERENCES LAS_MEDUSAS_DE_BOB.BI_Temporada,
	ID_Canal 					 BIGINT REFERENCES LAS_MEDUSAS_DE_BOB.BI_Canal_Venta,
	ID_Tipo_Servicio 			 SMALLINT REFERENCES LAS_MEDUSAS_DE_BOB.BI_Tipo_Servicio,

	Cantidad		INT NOT NULL,
	Importe_Total 	DECIMAL(18,2) NOT NULL,
	
	PRIMARY KEY(ID_Rango_Etario_Cliente, ID_Rango_Etario_Agente, ID_Tiempo, ID_Temporada, ID_Canal, ID_Tipo_Servicio)
);
GO

CREATE TABLE LAS_MEDUSAS_DE_BOB.BI_Propuesta(

	ID_Rango_Etario_Cliente BIGINT REFERENCES LAS_MEDUSAS_DE_BOB.BI_Rango_Etario_Cliente,
	ID_Rango_Etario_Agente  BIGINT REFERENCES LAS_MEDUSAS_DE_BOB.BI_Rango_Etario_Agente,
	ID_Tiempo BIGINT REFERENCES LAS_MEDUSAS_DE_BOB.BI_Tiempo,
	ID_Temporada SMALLINT REFERENCES LAS_MEDUSAS_DE_BOB.BI_Temporada,
	ID_Estado SMALLINT REFERENCES LAS_MEDUSAS_DE_BOB.BI_Estado,

	Cantidad				INT NOT NULL,
	Importe_Total 			DECIMAL(18,2) NOT NULL,
	Tiempo_Respuesta_Total 	DECIMAL(18,2) NOT NULL,
	Desvio_Total 			DECIMAL(18,2) NOT NULL,

	PRIMARY KEY(ID_Rango_Etario_Cliente, ID_Rango_Etario_Agente, ID_Tiempo, ID_Temporada, ID_Estado)
);
GO

CREATE TABLE LAS_MEDUSAS_DE_BOB.BI_Encuesta(
	ID_Rango_Etario_Cliente BIGINT REFERENCES LAS_MEDUSAS_DE_BOB.BI_Rango_Etario_Cliente,
	ID_Rango_Etario_Agente 	BIGINT REFERENCES LAS_MEDUSAS_DE_BOB.BI_Rango_Etario_Agente,
	ID_Aspecto 				SMALLINT REFERENCES LAS_MEDUSAS_DE_BOB.BI_Aspecto,
	ID_Tiempo 				BIGINT REFERENCES LAS_MEDUSAS_DE_BOB.BI_Tiempo,
	ID_Temporada 			SMALLINT REFERENCES LAS_MEDUSAS_DE_BOB.BI_Temporada,

	Cantidad					INT NOT NULL,
	Puntaje_Aspecto_Total 		DECIMAL(18,2) NOT NULL,
	PRIMARY KEY (ID_Rango_Etario_Cliente, ID_Rango_Etario_Agente, ID_Aspecto, ID_Tiempo, ID_Temporada)
);
GO

CREATE TABLE LAS_MEDUSAS_DE_BOB.BI_Solicitud(
	ID_Rango_Etario_Cliente	BIGINT REFERENCES LAS_MEDUSAS_DE_BOB.BI_Rango_Etario_Cliente,
	ID_Rango_Etario_Agente 	BIGINT REFERENCES LAS_MEDUSAS_DE_BOB.BI_Rango_Etario_Agente,
	ID_Tiempo				BIGINT REFERENCES LAS_MEDUSAS_DE_BOB.BI_Tiempo,
	ID_Temporada			SMALLINT REFERENCES LAS_MEDUSAS_DE_BOB.BI_Temporada,

	Cantidad				INT NOT NULL,
	Anticipacion_Total		DECIMAL(18,2) NOT NULL,

	PRIMARY KEY(ID_Rango_Etario_Cliente, ID_Rango_Etario_Agente, ID_Tiempo, ID_Temporada)						
);
GO

--FUNCIONES AUXILIARES PARA MIGRACIONES
--Cuatrimestre

CREATE FUNCTION LAS_MEDUSAS_DE_BOB.cuatrimestre (@fecha date)
RETURNS int
AS
BEGIN
		DECLARE @cuatrimestre INT

		SET @cuatrimestre =
			CASE
				WHEN month(@fecha) BETWEEN 1 AND 4 THEN 1
				WHEN month(@fecha) BETWEEN 5 AND 8 THEN 2
				WHEN month(@fecha) BETWEEN 9 AND 12 THEN 3
			END

		RETURN @cuatrimestre

END
GO
-- Temporada

CREATE FUNCTION LAS_MEDUSAS_DE_BOB.temporada (@fecha date)
RETURNS SMALLINT
AS
BEGIN
		DECLARE @temporadaId SMALLINT

		SET @temporadaId = 
			CASE
				WHEN month(@fecha) BETWEEN 1 AND 3 THEN (SELECT ID_Temporada FROM BI_Temporada WHERE Nombre_Temporada = 'Verano')
				WHEN month(@fecha) BETWEEN 4 AND 6 THEN (SELECT ID_Temporada FROM BI_Temporada WHERE Nombre_Temporada = 'Otoño')
				WHEN month(@fecha) BETWEEN 7 AND 9 THEN (SELECT ID_Temporada FROM BI_Temporada WHERE Nombre_Temporada = 'Invierno')
				WHEN month(@fecha) BETWEEN 10 AND 12 THEN (SELECT ID_Temporada FROM BI_Temporada WHERE Nombre_Temporada = 'Primavera')
			END				

		RETURN @temporadaId

END
GO
-- Tipo Servicio

CREATE FUNCTION LAS_MEDUSAS_DE_BOB.tipo_servicio (@nro_venta bigint)
RETURNS SMALLINT
AS
BEGIN
	DECLARE @tipo_servicio SMALLINT;

	IF @nro_venta IN (SELECT LAS_MEDUSAS_DE_BOB.Venta_Propuesta.Nro_Venta FROM LAS_MEDUSAS_DE_BOB.Venta_Propuesta)
	BEGIN
		SET @tipo_servicio= (SELECT ID_Tipo_Servicio FROM BI_Tipo_Servicio WHERE Descripcion = 'Propuesta a Medida')
	END
	ELSE
	BEGIN
		SET @tipo_servicio= (SELECT ID_Tipo_Servicio FROM BI_Tipo_Servicio WHERE Descripcion = 'Venta Directa')
	END

	RETURN @tipo_servicio
END
GO

-- Rango Etario Cliente
CREATE FUNCTION LAS_MEDUSAS_DE_BOB.rango_etario_cliente (@cod_cliente SMALLINT)
RETURNS BIGINT
AS
BEGIN

		DECLARE @rango_etario BIGINT

		DECLARE @edad INT

		SELECT 
			@edad = DATEDIFF(YEAR, C.Fecha_Nacimiento, GETDATE())
		FROM LAS_MEDUSAS_DE_BOB.Cliente C
		WHERE C.Cod_Cliente=@cod_cliente

		IF @edad > 50
			BEGIN
				SET @rango_etario=4
			END
		ELSE
			BEGIN
				SELECT 
					@rango_etario = ID_Rango_Etario_Cliente
				FROM LAS_MEDUSAS_DE_BOB.BI_Rango_Etario_Cliente E
				WHERE @edad>=E.Edad_Desde AND @edad <=E.Edad_Hasta
			END

		RETURN @rango_etario

END
GO

--Rango Etario Agente
CREATE FUNCTION LAS_MEDUSAS_DE_BOB.rango_etario_agente (@legajo SMALLINT)
RETURNS BIGINT
AS
BEGIN

		DECLARE @rango_etario BIGINT

		DECLARE @edad INT

		SELECT 
			@edad = DATEDIFF(YEAR, A.Fecha_Nacimiento, GETDATE())
		FROM LAS_MEDUSAS_DE_BOB.Agente A
		WHERE A.Legajo_Agente = @legajo

		IF @edad > 50
		BEGIN
			SET @rango_etario=3
		END
		ELSE
		BEGIN
			SELECT 
				@rango_etario = ID_Rango_Etario_Agente
			FROM LAS_MEDUSAS_DE_BOB.BI_Rango_Etario_Agente E
			WHERE @edad>=E.Edad_Desde AND @edad <=E.Edad_Hasta
		END

		RETURN @rango_etario

END
GO

-- Estado
CREATE FUNCTION LAS_MEDUSAS_DE_BOB.estado_propuesta (@nro_propuesta BIGINT)
RETURNS BIGINT
AS
BEGIN

		DECLARE @estado SMALLINT
		
		IF (@nro_propuesta IN (SELECT p.Nro_Propuesta FROM LAS_MEDUSAS_DE_BOB.Propuesta p 
			JOIN LAS_MEDUSAS_DE_BOB.Estado e ON p.Codigo_Estado = e.Codigo_Estado 
			WHERE e.Estado='Aceptada'))
			BEGIN

			SET @estado = (SELECT ID_Estado FROM LAS_MEDUSAS_DE_BOB.BI_Estado WHERE Nombre_Estado = 'Aceptada')

			END
		ELSE
			BEGIN

			SET @estado = (SELECT ID_Estado FROM LAS_MEDUSAS_DE_BOB.BI_Estado WHERE Nombre_Estado = 'Rechazada')

			END
		
		RETURN @estado

END
GO
-- Canal Venta
CREATE FUNCTION LAS_MEDUSAS_DE_BOB.canal_de_venta(@nro_venta BIGINT)
RETURNS BIGINT
AS
BEGIN
	DECLARE @id_canal BIGINT;
	DECLARE @canal NVARCHAR(255);
	
	SET @canal = (SELECT Nombre_Canal FROM LAS_MEDUSAS_DE_BOB.Venta v 
	JOIN LAS_MEDUSAS_DE_BOB.Canal_Venta cv ON v.codigo_canal = cv.codigo_canal WHERE Nro_Venta = @nro_venta)

	SET @id_canal = (SELECT ID_Canal FROM LAS_MEDUSAS_DE_BOB.BI_Canal_Venta WHERE Nombre_Canal = @canal)

	RETURN @id_canal
END
GO

-- Tiempo
CREATE FUNCTION LAS_MEDUSAS_DE_BOB.tiempo (@fecha DATE)
RETURNS BIGINT
BEGIN

	DECLARE @ID_tiempo BIGINT

	SELECT
		@ID_Tiempo = T.ID_Tiempo
	FROM LAS_MEDUSAS_DE_BOB.BI_Tiempo T
	WHERE T.Anio=year(@fecha) AND T.Mes = month(@fecha)

	RETURN @ID_Tiempo

END
GO

-- ID_Aspecto 

CREATE FUNCTION LAS_MEDUSAS_DE_BOB.id_aspecto (@Cod_Aspecto SMALLINT)
RETURNS SMALLINT
AS
BEGIN
	DECLARE @ID_Aspecto SMALLINT

	DECLARE @Nombre_Aspecto NVARCHAR(255)

	SELECT
		@Nombre_Aspecto = A.Nombre_Aspecto
	FROM LAS_MEDUSAS_DE_BOB.Aspecto A
	WHERE A.ID_Aspecto=@Cod_Aspecto

	SELECT
		@ID_Aspecto=BA.ID_Aspecto
	FROM LAS_MEDUSAS_DE_BOB.BI_Aspecto BA
	WHERE BA.Descripcion=@Nombre_Aspecto

	RETURN @ID_Aspecto
	
END
GO

-- STORE PROCEDURES

-- MIGRAR TABLAS DE DIMENSIONES
-- TIEMPO
CREATE PROCEDURE LAS_MEDUSAS_DE_BOB.Migrar_BI_Tiempo
AS
BEGIN
	INSERT INTO BI_Tiempo (Anio, Cuatrimestre, Mes)
	((SELECT YEAR(Fecha), LAS_MEDUSAS_DE_BOB.cuatrimestre(Fecha), MONTH(Fecha)
	FROM LAS_MEDUSAS_DE_BOB.Venta)
	UNION
	(SELECT YEAR(Fecha_Solicitud), LAS_MEDUSAS_DE_BOB.cuatrimestre(Fecha_Solicitud), MONTH(Fecha_Solicitud)
	FROM LAS_MEDUSAS_DE_BOB.Solicitud)
	UNION
	(SELECT YEAR(Fecha_Inicio_Tentativa), LAS_MEDUSAS_DE_BOB.cuatrimestre(Fecha_Inicio_Tentativa), MONTH(Fecha_Inicio_Tentativa)
	FROM LAS_MEDUSAS_DE_BOB.Solicitud)
	UNION
	(SELECT YEAR(Fecha_Fin_Tentativa), LAS_MEDUSAS_DE_BOB.cuatrimestre(Fecha_Fin_Tentativa), MONTH(Fecha_Fin_Tentativa)
	FROM LAS_MEDUSAS_DE_BOB.Solicitud)
	UNION
	(SELECT YEAR(Fecha_Emision), LAS_MEDUSAS_DE_BOB.cuatrimestre(Fecha_Emision), MONTH(Fecha_Emision)
	FROM LAS_MEDUSAS_DE_BOB.Propuesta)
	UNION
	(SELECT YEAR(Fecha_Fin_Vigencia), LAS_MEDUSAS_DE_BOB.cuatrimestre(Fecha_Fin_Vigencia), MONTH(Fecha_Fin_Vigencia)
	FROM LAS_MEDUSAS_DE_BOB.Propuesta)
	UNION	
	(SELECT YEAR(Fecha_Inicio_Viaje), LAS_MEDUSAS_DE_BOB.cuatrimestre(Fecha_Inicio_Viaje), MONTH(Fecha_Inicio_Viaje)
	FROM LAS_MEDUSAS_DE_BOB.Propuesta)
	UNION 	
	(SELECT YEAR(Fecha_Fin_Viaje), LAS_MEDUSAS_DE_BOB.cuatrimestre(Fecha_Fin_Viaje), MONTH(Fecha_Fin_Viaje)
	FROM LAS_MEDUSAS_DE_BOB.Propuesta)
	UNION
	(SELECT YEAR(Fecha_Encuesta), LAS_MEDUSAS_DE_BOB.cuatrimestre(Fecha_Encuesta), MONTH(Fecha_Encuesta)
	FROM LAS_MEDUSAS_DE_BOB.Encuesta)
	)
END
GO

-- RANGO ETARIO CLIENTE
CREATE PROCEDURE LAS_MEDUSAS_DE_BOB.Migrar_BI_Rango_Etario_Cliente
AS
BEGIN
	INSERT INTO LAS_MEDUSAS_DE_BOB.BI_Rango_Etario_Cliente(Descripcion, Edad_Desde, Edad_Hasta)
	VALUES ('Menor de 25 años inclusive',0,25)
	
	INSERT INTO LAS_MEDUSAS_DE_BOB.BI_Rango_Etario_Cliente(Descripcion, Edad_Desde, Edad_Hasta)
	VALUES ('Entre 25 y 35 años inclusive',26,35)
	
	INSERT INTO LAS_MEDUSAS_DE_BOB.BI_Rango_Etario_Cliente(Descripcion, Edad_Desde, Edad_Hasta)
	VALUES ('Entre 35 y 50 años inclusive',36,50)
	
	INSERT INTO LAS_MEDUSAS_DE_BOB.BI_Rango_Etario_Cliente(Descripcion, Edad_Desde)
	VALUES ('Mayor de 50 años',51)
END
GO

-- RANGO ETARIO AGENTE
CREATE PROCEDURE LAS_MEDUSAS_DE_BOB.Migrar_BI_Rango_Etario_Agente
AS
BEGIN 

	INSERT INTO LAS_MEDUSAS_DE_BOB.BI_Rango_Etario_Agente(Descripcion, Edad_Desde, Edad_Hasta) VALUES('Entre 25 y 35 años', 25, 35)
	INSERT INTO LAS_MEDUSAS_DE_BOB.BI_Rango_Etario_Agente(Descripcion, Edad_Desde, Edad_Hasta) VALUES('Entre 35 y 50 años', 36, 50)
	INSERT INTO LAS_MEDUSAS_DE_BOB.BI_Rango_Etario_Agente(Descripcion, Edad_Desde) VALUES('Mayor de 50 años', 51)

END
GO

-- TEMPORADA
CREATE PROCEDURE LAS_MEDUSAS_DE_BOB.Migrar_BI_Temporada
AS
BEGIN

	
	INSERT INTO LAS_MEDUSAS_DE_BOB.BI_Temporada (Nombre_Temporada, Mes_Desde, Mes_Hasta)
		VALUES ('Verano', 1, 3)

	INSERT INTO LAS_MEDUSAS_DE_BOB.BI_Temporada (Nombre_Temporada, Mes_Desde, Mes_Hasta)
		VALUES ('Otoño', 4, 6)

	INSERT INTO LAS_MEDUSAS_DE_BOB.BI_Temporada (Nombre_Temporada, Mes_Desde, Mes_Hasta)
		VALUES ('Invierno', 7, 9)

	INSERT INTO LAS_MEDUSAS_DE_BOB.BI_Temporada (Nombre_Temporada, Mes_Desde, Mes_Hasta)
		VALUES ('Primavera', 10, 12)

END
GO

-- TIPO SERVICIO
CREATE PROCEDURE LAS_MEDUSAS_DE_BOB.Migrar_BI_Tipo_Servicio
AS
BEGIN
	INSERT INTO LAS_MEDUSAS_DE_BOB.BI_Tipo_Servicio (Descripcion)
	VALUES ('Venta Directa'), ('Propuesta a Medida')
END
GO

-- CANAL VENTA
CREATE PROCEDURE LAS_MEDUSAS_DE_BOB.Migrar_BI_Canal_Venta
AS
BEGIN
	INSERT INTO LAS_MEDUSAS_DE_BOB.BI_Canal_Venta(Nombre_Canal)
	(SELECT Nombre_Canal FROM LAS_MEDUSAS_DE_BOB.Canal_Venta)
END
GO

-- ESTADO
CREATE PROCEDURE LAS_MEDUSAS_DE_BOB.Migrar_BI_Estado
AS
BEGIN

	INSERT INTO LAS_MEDUSAS_DE_BOB.BI_Estado(Nombre_Estado)
	(SELECT Estado FROM LAS_MEDUSAS_DE_BOB.Estado)
END
GO

-- ASPECTO
CREATE PROCEDURE LAS_MEDUSAS_DE_BOB.Migrar_BI_Aspecto
AS
BEGIN

	INSERT INTO LAS_MEDUSAS_DE_BOB.BI_Aspecto (Descripcion)
	(SELECT Nombre_Aspecto FROM LAS_MEDUSAS_DE_BOB.Aspecto)
END
GO

-- MIGRACIONES DE TABLAS DE HECHOS

-- VENTA

CREATE PROCEDURE LAS_MEDUSAS_DE_BOB.Migrar_BI_Venta
AS
BEGIN
	INSERT INTO LAS_MEDUSAS_DE_BOB.BI_Venta (ID_Rango_Etario_Cliente, ID_Rango_Etario_Agente, ID_Tipo_Servicio, ID_Tiempo, ID_Temporada, ID_Canal, Cantidad, Importe_Total)
	(
		SELECT
			RC.ID_Rango_Etario_Cliente,
			RA.ID_Rango_Etario_Agente,
			TS.ID_Tipo_Servicio,
			T.ID_Tiempo,
			TE.ID_Temporada,
			CV.ID_Canal,

			COUNT(*) as Cantidad,
			SUM(V.Importe_Total) as Importe_Total
	
		FROM LAS_MEDUSAS_DE_BOB.Venta V

		JOIN LAS_MEDUSAS_DE_BOB.BI_Rango_Etario_Cliente RC ON RC.ID_Rango_Etario_Cliente=LAS_MEDUSAS_DE_BOB.rango_etario_cliente(V.Cod_Cliente)
		JOIN LAS_MEDUSAS_DE_BOB.BI_Rango_Etario_Agente RA ON RA.ID_Rango_Etario_Agente=LAS_MEDUSAS_DE_BOB.rango_etario_agente(V.Legajo_Agente)
		JOIN LAS_MEDUSAS_DE_BOB.BI_Tipo_Servicio TS ON TS.ID_Tipo_Servicio=LAS_MEDUSAS_DE_BOB.tipo_servicio(V.Nro_Venta)
		JOIN LAS_MEDUSAS_DE_BOB.BI_Tiempo T ON T.ID_Tiempo=LAS_MEDUSAS_DE_BOB.tiempo(V.Fecha)
		JOIN LAS_MEDUSAS_DE_BOB.BI_Temporada TE ON TE.ID_Temporada=LAS_MEDUSAS_DE_BOB.temporada(V.Fecha)
		JOIN LAS_MEDUSAS_DE_BOB.BI_Canal_Venta CV ON CV.ID_Canal=LAS_MEDUSAS_DE_BOB.canal_de_venta(V.Nro_Venta)

		GROUP BY	RC.ID_Rango_Etario_Cliente,
					RA.ID_Rango_Etario_Agente,
					TS.ID_Tipo_Servicio,
					T.ID_Tiempo,
					TE.ID_Temporada,
					CV.ID_Canal
	)

END
GO

-- PROPUESTA
CREATE PROCEDURE LAS_MEDUSAS_DE_BOB.Migrar_BI_Propuesta
AS
BEGIN

	INSERT INTO LAS_MEDUSAS_DE_BOB.BI_Propuesta (ID_Rango_Etario_Cliente, ID_Rango_Etario_Agente, ID_Estado, ID_Temporada, ID_Tiempo, Cantidad, Importe_Total, Tiempo_Respuesta_Total, Desvio_Total)
	(
	SELECT 
		EC.ID_Rango_Etario_Cliente,
		EA.ID_Rango_Etario_Agente,
		E.ID_Estado,
		TE.ID_Temporada,
		T.ID_Tiempo,

		COUNT(*) as Cantidad,
		SUM(P.Importe_Total) as Importe_Total,
		SUM(DATEDIFF(DAY, S.Fecha_Solicitud, P.Fecha_Emision)) as Tiempo_Respuesta_Total,
		SUM(P.Importe_Total - S.Presupuesto_Estimado) as Desvio_Total

	FROM LAS_MEDUSAS_DE_BOB.Propuesta P

	JOIN LAS_MEDUSAS_DE_BOB.Solicitud S ON S.Nro_Solicitud=P.Nro_Solicitud

	JOIN LAS_MEDUSAS_DE_BOB.BI_Rango_Etario_Cliente EC ON EC.ID_Rango_Etario_Cliente = LAS_MEDUSAS_DE_BOB.rango_etario_cliente(S.Cod_Cliente)
	JOIN LAS_MEDUSAS_DE_BOB.BI_Rango_Etario_Agente EA ON EA.ID_Rango_Etario_Agente = LAS_MEDUSAS_DE_BOB.rango_etario_agente(S.Legajo_Agente)
	JOIN LAS_MEDUSAS_DE_BOB.BI_Estado E ON E.ID_Estado = LAS_MEDUSAS_DE_BOB.estado_propuesta(P.Nro_Propuesta)
	JOIN LAS_MEDUSAS_DE_BOB.BI_Temporada TE ON TE.ID_Temporada = LAS_MEDUSAS_DE_BOB.temporada(P.Fecha_Inicio_Viaje)
	JOIN LAS_MEDUSAS_DE_BOB.BI_Tiempo T ON T.ID_Tiempo = LAS_MEDUSAS_DE_BOB.tiempo(P.Fecha_Inicio_Viaje)

	GROUP BY	EC.ID_Rango_Etario_Cliente,
				EA.ID_Rango_Etario_Agente,
				E.ID_Estado,
				TE.ID_Temporada,
				T.ID_Tiempo
	)
END
-- ENCUESTA
GO

CREATE PROCEDURE LAS_MEDUSAS_DE_BOB.Migrar_BI_Encuesta
AS
BEGIN
	INSERT INTO LAS_MEDUSAS_DE_BOB.BI_Encuesta (ID_Rango_Etario_Cliente, ID_Rango_Etario_Agente, ID_Aspecto, ID_Tiempo, ID_Temporada, Cantidad, Puntaje_Aspecto_Total)
	(
		SELECT	
			EC.ID_Rango_Etario_Cliente,
			EA.ID_Rango_Etario_Agente,
			BA.ID_Aspecto,
			T.ID_Tiempo,
			TE.ID_Temporada,

			COUNT(*) as Cantidad,
			SUM(A.Aspecto_Puntaje) as Puntaje_Aspecto_Total

		FROM LAS_MEDUSAS_DE_BOB.Aspecto_Encuesta A

		JOIN LAS_MEDUSAS_DE_BOB.Encuesta E ON A.Codigo_Encuesta = E.Codigo_Encuesta

		JOIN LAS_MEDUSAS_DE_BOB.BI_Rango_Etario_Cliente EC ON EC.ID_Rango_Etario_Cliente=LAS_MEDUSAS_DE_BOB.rango_etario_cliente(E.Cod_Cliente)
		JOIN LAS_MEDUSAS_DE_BOB.BI_Rango_Etario_Agente EA ON EA.ID_Rango_Etario_Agente=LAS_MEDUSAS_DE_BOB.rango_etario_agente(E.Legajo_Agente)
		JOIN LAS_MEDUSAS_DE_BOB.BI_Aspecto BA ON BA.ID_Aspecto=LAS_MEDUSAS_DE_BOB.id_aspecto(A.ID_Aspecto)
		JOIN LAS_MEDUSAS_DE_BOB.BI_Tiempo T ON T.ID_Tiempo=LAS_MEDUSAS_DE_BOB.tiempo(E.Fecha_Encuesta)
		JOIN LAS_MEDUSAS_DE_BOB.BI_Temporada TE ON TE.ID_Temporada=LAS_MEDUSAS_DE_BOB.temporada(E.Fecha_Encuesta)
	
		GROUP BY	EC.ID_Rango_Etario_Cliente,
					EA.ID_Rango_Etario_Agente,
					BA.ID_Aspecto,
					T.ID_Tiempo,
					TE.ID_Temporada
	)
END

-- SOLICITUD
GO

CREATE PROCEDURE LAS_MEDUSAS_DE_BOB.Migrar_BI_Solicitud
AS
BEGIN
	INSERT INTO LAS_MEDUSAS_DE_BOB.BI_Solicitud (ID_Rango_Etario_Cliente, ID_Rango_Etario_Agente, ID_Tiempo, ID_Temporada, Cantidad, Anticipacion_Total)
	(
		SELECT 
			RC.ID_Rango_Etario_Cliente,
			RA.ID_Rango_Etario_Agente,
			T.ID_Tiempo,
			TE.ID_Temporada,

			COUNT(*) as Cantidad,
			SUM(DATEDIFF(DAY, S.Fecha_Solicitud, S.Fecha_Inicio_Tentativa)) as Anticipacion_Total

		FROM LAS_MEDUSAS_DE_BOB.Solicitud S

		JOIN LAS_MEDUSAS_DE_BOB.BI_Rango_Etario_Cliente RC ON RC.ID_Rango_Etario_Cliente=LAS_MEDUSAS_DE_BOB.rango_etario_cliente(S.Cod_Cliente)
		JOIN LAS_MEDUSAS_DE_BOB.BI_Rango_Etario_Agente RA ON RA.ID_Rango_Etario_Agente=LAS_MEDUSAS_DE_BOB.rango_etario_agente(S.Legajo_Agente)
		JOIN LAS_MEDUSAS_DE_BOB.BI_Tiempo T ON T.ID_Tiempo = LAS_MEDUSAS_DE_BOB.tiempo(S.Fecha_Solicitud)
		JOIN LAS_MEDUSAS_DE_BOB.BI_Temporada TE ON TE.ID_Temporada = LAS_MEDUSAS_DE_BOB.temporada(S.Fecha_Solicitud)

		GROUP BY	RC.ID_Rango_Etario_Cliente,
					RA.ID_Rango_Etario_Agente,
					T.ID_Tiempo,
					TE.ID_Temporada
	)
END

-- EJECUCION DE LOS STORE PROCEDURES
GO

--Tablas de DIMENSIONES
EXEC LAS_MEDUSAS_DE_BOB.Migrar_BI_Tiempo
EXEC LAS_MEDUSAS_DE_BOB.Migrar_BI_Rango_Etario_Cliente
EXEC LAS_MEDUSAS_DE_BOB.Migrar_BI_Rango_Etario_Agente
EXEC LAS_MEDUSAS_DE_BOB.Migrar_BI_Temporada
EXEC LAS_MEDUSAS_DE_BOB.Migrar_BI_Tipo_Servicio
EXEC LAS_MEDUSAS_DE_BOB.Migrar_BI_Canal_Venta
EXEC LAS_MEDUSAS_DE_BOB.Migrar_BI_Estado
EXEC LAS_MEDUSAS_DE_BOB.Migrar_BI_Aspecto

--Tablas de HECHOS
EXEC LAS_MEDUSAS_DE_BOB.Migrar_BI_Venta
EXEC LAS_MEDUSAS_DE_BOB.Migrar_BI_Propuesta
EXEC LAS_MEDUSAS_DE_BOB.Migrar_BI_Encuesta
EXEC LAS_MEDUSAS_DE_BOB.Migrar_BI_Solicitud


--VISTAS

--1)
GO
CREATE VIEW LAS_MEDUSAS_DE_BOB.Vista_Ticket_Promedio 
(Rango_Etario_Cliente, Canal_Venta, Año, Mes, Valor_Promedio)
AS
SELECT 
	Descripcion, 
	Nombre_Canal, 
	Anio, 
	Mes ,
	CAST(SUM(Importe_Total)/SUM(Cantidad) AS DECIMAL(18,2))
FROM LAS_MEDUSAS_DE_BOB.BI_Venta BIv JOIN LAS_MEDUSAS_DE_BOB.BI_Rango_Etario_Cliente BIrec ON (BIv.ID_Rango_Etario_Cliente = BIrec.ID_Rango_Etario_Cliente)
JOIN LAS_MEDUSAS_DE_BOB.BI_Canal_Venta BIcv ON (BIv.ID_Canal = BIcv.ID_Canal)
JOIN LAS_MEDUSAS_DE_BOB.BI_Tiempo BItiemp ON (BIv.ID_Tiempo = BItiemp.ID_Tiempo)
GROUP BY Descripcion, Nombre_Canal, Anio, Mes
GO

--2)
CREATE VIEW LAS_MEDUSAS_DE_BOB.Vista_Distribucion_De_Facturacion
(Año,Cuatrimestre,Tipo_Venta,Porcentaje_Facturacion)
AS
SELECT 
	BItiempo.Anio, 
	BItiempo.Cuatrimestre , 
	BIts.Descripcion, 
	CAST(
	CAST (SUM(BIvent.Cantidad) AS DECIMAL(10,2))/

	CAST((SELECT SUM(V.Cantidad)FROM LAS_MEDUSAS_DE_BOB.BI_Venta v JOIN LAS_MEDUSAS_DE_BOB.BI_Tiempo t ON 
		t.ID_Tiempo=v.ID_Tiempo WHERE t.Anio=BItiempo.Anio AND t.Cuatrimestre=BItiempo.Cuatrimestre) AS DECIMAL(10,2))*100 
	
	AS DECIMAL(8,2))
	

FROM LAS_MEDUSAS_DE_BOB.BI_Venta BIvent

JOIN LAS_MEDUSAS_DE_BOB.BI_Tipo_Servicio BIts ON Bits.ID_Tipo_Servicio = BIvent.ID_Tipo_Servicio
JOIN LAS_MEDUSAS_DE_BOB.BI_Tiempo BItiempo ON BItiempo.ID_Tiempo = BIvent.ID_Tiempo

GROUP BY
	BItiempo.Anio, BItiempo.Cuatrimestre, BIts.Descripcion


--3)
GO
CREATE VIEW LAS_MEDUSAS_DE_BOB.Vista_Ranking_Solicitudes 
(Año, Temporada, Edad_Cliente, Cantidad)
AS
SELECT 
	TI.Anio as ANIO,
	T.Nombre_Temporada as TEMPORADA,
	C.Descripcion as EDAD_CLIENTE,
	SUM(Cantidad) as CANTIDAD
	
FROM LAS_MEDUSAS_DE_BOB.BI_Solicitud S

JOIN LAS_MEDUSAS_DE_BOB.BI_Tiempo TI ON TI.ID_Tiempo=S.ID_Tiempo

JOIN LAS_MEDUSAS_DE_BOB.BI_Temporada T ON T.ID_Temporada=S.ID_Temporada

JOIN LAS_MEDUSAS_DE_BOB.BI_Rango_Etario_Cliente C ON C.ID_Rango_Etario_Cliente=S.ID_Rango_Etario_Cliente

GROUP BY	TI.Anio,
			T.Nombre_Temporada, 
			C.Descripcion
GO
--4)
GO
CREATE VIEW LAS_MEDUSAS_DE_BOB.Vista_Anticipacion_Promedio
(Año, Cuatrimestre, Edad_Cliente, Anticipacion_Promedio)
AS
SELECT 
	T.Anio as AÑO,
	T.Cuatrimestre as CUATRIMESTRE,
	C.Descripcion as EDAD_CLIENTE,
	CAST (SUM(S.Anticipacion_Total)/SUM(S.Cantidad) AS DECIMAL(18,2)) as ANTICIPACION_PROMEDIO

FROM LAS_MEDUSAS_DE_BOB.BI_Solicitud S

JOIN LAS_MEDUSAS_DE_BOB.BI_Tiempo T ON T.ID_Tiempo=S.ID_Tiempo
JOIN LAS_MEDUSAS_DE_BOB.BI_Rango_Etario_Cliente C ON C.ID_Rango_Etario_Cliente=S.ID_Rango_Etario_Cliente

GROUP BY	T.Anio, T.Cuatrimestre,
			C.Descripcion


-- 5)
GO
CREATE VIEW LAS_MEDUSAS_DE_BOB.Vista_Tasa_Aceptacion_Propuestas
(Año, Cuatrimestre, Porcentaje_Propuestas_Aceptadas)
AS
SELECT t.Anio, t.Cuatrimestre, 
	   CAST(CAST(SUM(CASE WHEN e.Nombre_Estado='Aceptada' THEN p.Cantidad ELSE 0 END) AS DECIMAL(10,2))/CAST(SUM(p.Cantidad) AS DECIMAL(10,2))*100 AS DECIMAL(4,2))
FROM LAS_MEDUSAS_DE_BOB.BI_Propuesta p 
JOIN LAS_MEDUSAS_DE_BOB.BI_Tiempo t ON p.ID_Tiempo=t.ID_Tiempo
JOIN LAS_MEDUSAS_DE_BOB.BI_Estado e ON p.ID_Estado=e.ID_Estado
GROUP BY t.Anio, t.Cuatrimestre


--6)
GO
CREATE VIEW LAS_MEDUSAS_DE_BOB.Vista_Cotizacion_Promedio_Temporada
(Año, Temporada, Importe_Promedio_Propuesta)
AS
SELECT Anio, Nombre_Temporada, CAST(SUM(Importe_Total)/SUM(Cantidad) AS DECIMAL(18,2))
FROM LAS_MEDUSAS_DE_BOB.BI_Propuesta BIp JOIN LAS_MEDUSAS_DE_BOB.BI_Tiempo BItiem ON (BIp.ID_Tiempo = BItiem.ID_Tiempo)
JOIN LAS_MEDUSAS_DE_BOB.BI_Temporada BItemp ON (BIp.ID_Temporada = BItemp.ID_Temporada)
GROUP BY Anio, Nombre_Temporada


--7)
GO
CREATE VIEW LAS_MEDUSAS_DE_BOB.Vista_Tiempo_Respuesta_Promedio
(Año, Mes, Edad_Agente, Tiempo_Respuesta_Promedio)
AS
SELECT 
		T.Anio as AÑO,
		T.Mes as MES,
		A.Descripcion as EDAD_AGENTE, 
		CAST (SUM(P.Tiempo_Respuesta_Total)/SUM(P.Cantidad) AS DECIMAL (18,2)) as TIEMPO_RESPUESTA_PROMEDIO

FROM LAS_MEDUSAS_DE_BOB.BI_Propuesta P

JOIN LAS_MEDUSAS_DE_BOB.BI_Tiempo T ON T.ID_Tiempo = P.ID_Tiempo
JOIN LAS_MEDUSAS_DE_BOB.BI_Rango_Etario_Agente A ON A.ID_Rango_Etario_Agente = P.ID_Rango_Etario_Agente

GROUP BY	T.Anio, T.Mes,
			A.Descripcion


--8)
GO
CREATE VIEW LAS_MEDUSAS_DE_BOB.Vista_Desvio_De_Presupuesto
(Desvio_Promedio)
AS
SELECT CAST(SUM(Desvio_Total) / SUM(Cantidad) AS DECIMAL(18,2))
FROM LAS_MEDUSAS_DE_BOB.BI_Propuesta 


--9)
GO
CREATE VIEW LAS_MEDUSAS_DE_BOB.Vista_Ranking_Aspectos
(Aspecto, Año, Cuatrimestre, Puntaje_Promedio)
AS
SELECT Descripcion, Anio, Cuatrimestre, CAST(SUM(Puntaje_Aspecto_Total)/SUM(Cantidad) AS DECIMAL(18,2))
FROM LAS_MEDUSAS_DE_BOB.BI_Encuesta BIe JOIN LAS_MEDUSAS_DE_BOB.BI_Aspecto BIa ON (BIa.ID_Aspecto = BIe.ID_Aspecto)
JOIN LAS_MEDUSAS_DE_BOB.BI_Tiempo BItiemp ON (BItiemp.ID_Tiempo = BIe.ID_Tiempo)
GROUP BY Descripcion, Anio, Cuatrimestre


--10)
GO
CREATE VIEW LAS_MEDUSAS_DE_BOB.Vista_Satisfaccion_Por_Agente
(Rango_Etario_Agente, Año, Mes, Puntaje_Promedio)
AS 
SELECT BIrea.Descripcion, BItiempo.Anio, BItiempo.Mes, CAST(SUM(BIenc.Puntaje_Aspecto_Total)/SUM(BIenc.Cantidad) AS DECIMAL(18,2))
FROM LAS_MEDUSAS_DE_BOB.BI_Encuesta BIenc
JOIN LAS_MEDUSAS_DE_BOB.BI_Rango_Etario_Agente BIrea ON BIenc.ID_Rango_Etario_Agente = BIrea.ID_Rango_Etario_Agente
JOIN LAS_MEDUSAS_DE_BOB.BI_Tiempo BItiempo ON BIenc.ID_Tiempo = BItiempo.ID_Tiempo
GROUP BY BIrea.Descripcion, BItiempo.Mes, BItiempo.Anio


-- ELIMINAR FUNCIONES AUXILIARES
GO
DROP FUNCTION LAS_MEDUSAS_DE_BOB.cuatrimestre
DROP FUNCTION LAS_MEDUSAS_DE_BOB.temporada
DROP FUNCTION LAS_MEDUSAS_DE_BOB.tipo_servicio
DROP FUNCTION LAS_MEDUSAS_DE_BOB.rango_etario_cliente
DROP FUNCTION LAS_MEDUSAS_DE_BOB.rango_etario_agente
DROP FUNCTION LAS_MEDUSAS_DE_BOB.estado_propuesta
DROP FUNCTION LAS_MEDUSAS_DE_BOB.canal_de_venta
DROP FUNCTION LAS_MEDUSAS_DE_BOB.tiempo
DROP FUNCTION LAS_MEDUSAS_DE_BOB.id_aspecto

-- ELIMINAR STORE PROCEDURES

DROP PROCEDURE LAS_MEDUSAS_DE_BOB.Migrar_BI_Tiempo
DROP PROCEDURE LAS_MEDUSAS_DE_BOB.Migrar_BI_Rango_Etario_Cliente
DROP PROCEDURE LAS_MEDUSAS_DE_BOB.Migrar_BI_Rango_Etario_Agente
DROP PROCEDURE LAS_MEDUSAS_DE_BOB.Migrar_BI_Temporada
DROP PROCEDURE LAS_MEDUSAS_DE_BOB.Migrar_BI_Tipo_Servicio
DROP PROCEDURE LAS_MEDUSAS_DE_BOB.Migrar_BI_Canal_Venta
DROP PROCEDURE LAS_MEDUSAS_DE_BOB.Migrar_BI_Estado
DROP PROCEDURE LAS_MEDUSAS_DE_BOB.Migrar_BI_Aspecto

DROP PROCEDURE LAS_MEDUSAS_DE_BOB.Migrar_BI_Venta
DROP PROCEDURE LAS_MEDUSAS_DE_BOB.Migrar_BI_Propuesta
DROP PROCEDURE LAS_MEDUSAS_DE_BOB.Migrar_BI_Encuesta
DROP PROCEDURE LAS_MEDUSAS_DE_BOB.Migrar_BI_Solicitud