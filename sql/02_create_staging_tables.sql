USE BankDW;
GO

CREATE TABLE stg.Clientes_Silver (
	id_cliente		INT NOT NULL,
	nombre			VARCHAR(100) NULL,
	fecha_registro	DATE NULL,
	segmento		VARCHAR(30) NULL,
	pais			VARCHAR(10) NULL
);


CREATE TABLE stg.Cuentas_Silver (
	id_cuenta		INT NOT NULL,
	id_cliente		INT NOT NULL,
	tipo_cuenta		VARCHAR(30) NULL,
	fecha_apertura	DATE NULL,
	saldo_actual	DECIMAL(18,2) NULL
);

CREATE TABLE stg.Transacciones_Silver (
	id_transaccion	INT NOT NULL,
	id_cuenta		INT NOT NULL,
	fecha			DATE NULL,
	tipo			VARCHAR(20) NULL,
	monto			DECIMAL(18,2) NULL,
	canal			VARCHAR(20) NULL,
	comision		DECIMAL(18,2) NULL,
);
