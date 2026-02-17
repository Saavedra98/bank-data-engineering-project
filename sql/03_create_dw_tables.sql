USE BankDW;
GO


CREATE TABLE dw.DimCliente (
    ClienteKey     INT IDENTITY(1,1) PRIMARY KEY,
    id_cliente     INT NOT NULL UNIQUE,
    nombre         VARCHAR(100) NULL,
    fecha_registro DATE NULL,
    segmento       VARCHAR(30) NULL,
    pais           VARCHAR(10) NULL
);

CREATE TABLE dw.DimCuenta (
    CuentaKey      INT IDENTITY(1,1) PRIMARY KEY,
    id_cuenta      INT NOT NULL UNIQUE,
    id_cliente     INT NOT NULL,
    tipo_cuenta    VARCHAR(30) NULL,
    fecha_apertura DATE NULL,
    saldo_actual   DECIMAL(18,2) NULL
);

CREATE TABLE dw.DimFecha (
    FechaKey   INT PRIMARY KEY,      -- formato YYYYMMDD
    Fecha      DATE NOT NULL,
    Anio       INT NOT NULL,
    Mes        INT NOT NULL,
    Dia        INT NOT NULL
);

CREATE TABLE dw.FactTransaccion (
    TransaccionKey  BIGINT IDENTITY(1,1) PRIMARY KEY,
    id_transaccion  INT NOT NULL UNIQUE,
    id_cuenta       INT NOT NULL,
    FechaKey        INT NULL,
    tipo            VARCHAR(20) NULL,
    canal           VARCHAR(20) NULL,
    monto           DECIMAL(18,2) NULL,
    comision        DECIMAL(18,2) NULL
);

