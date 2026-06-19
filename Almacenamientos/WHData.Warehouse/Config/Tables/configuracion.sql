CREATE TABLE [Config].[configuracion] (

	[CLIENT_ID] varchar(255) NOT NULL, 
	[CLIENT_SECRET] varchar(255) NOT NULL, 
	[TENANT_ID] varchar(255) NOT NULL, 
	[ENVIRONMENT] varchar(100) NOT NULL, 
	[BC_SCOPE] varchar(255) NOT NULL, 
	[REQUEST_TIMEOUT] int NOT NULL, 
	[FECHA_CREACION] datetime2(6) NOT NULL
);