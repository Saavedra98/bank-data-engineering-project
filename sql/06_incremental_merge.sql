USE BankDW;
GO

---- Merge para dw.DimCliente

MERGE dw.DimCliente AS tgt
USING stg.Clientes_Silver AS src
ON tgt.id_cliente = src.id_cliente
WHEN MATCHED AND (
       ISNULL(tgt.nombre,'')        <> ISNULL(src.nombre,'')
    OR ISNULL(tgt.segmento,'')      <> ISNULL(src.segmento,'')
    OR ISNULL(tgt.pais,'')          <> ISNULL(src.pais,'')
    OR ISNULL(tgt.fecha_registro,'19000101') <> ISNULL(src.fecha_registro,'19000101')
)
THEN UPDATE SET
    tgt.nombre = src.nombre,
    tgt.segmento = src.segmento,
    tgt.pais = src.pais,
    tgt.fecha_registro = src.fecha_registro
WHEN NOT MATCHED BY TARGET
THEN INSERT (id_cliente, nombre, fecha_registro, segmento, pais)
     VALUES (src.id_cliente, src.nombre, src.fecha_registro, src.segmento, src.pais);
GO

SELECT COUNT(*) AS DimCliente FROM dw.DimCliente;


---- Merge para dw.DimCuenta

MERGE dw.DimCuenta AS tgt
USING stg.Cuentas_Silver AS src
ON tgt.id_cuenta = src.id_cuenta
WHEN MATCHED AND (
       ISNULL(tgt.id_cliente,-1)    <> ISNULL(src.id_cliente,-1)
    OR ISNULL(tgt.tipo_cuenta,'')   <> ISNULL(src.tipo_cuenta,'')
    OR ISNULL(tgt.fecha_apertura,'19000101') <> ISNULL(src.fecha_apertura,'19000101')
    OR ISNULL(tgt.saldo_actual,0)   <> ISNULL(src.saldo_actual,0)
)
THEN UPDATE SET
    tgt.id_cliente = src.id_cliente,
    tgt.tipo_cuenta = src.tipo_cuenta,
    tgt.fecha_apertura = src.fecha_apertura,
    tgt.saldo_actual = src.saldo_actual
WHEN NOT MATCHED BY TARGET
THEN INSERT (id_cuenta, id_cliente, tipo_cuenta, fecha_apertura, saldo_actual)
     VALUES (src.id_cuenta, src.id_cliente, src.tipo_cuenta, src.fecha_apertura, src.saldo_actual);
GO

SELECT COUNT(*) AS DimCuenta FROM dw.DimCuenta;

---- Upsert para dw.DimFecha

INSERT INTO dw.DimFecha (FechaKey, Fecha, Anio, Mes, Dia)
SELECT
    CAST(CONVERT(varchar(8), t.fecha, 112) AS INT) AS FechaKey,
    t.fecha AS Fecha,
    YEAR(t.fecha) AS Anio,
    MONTH(t.fecha) AS Mes,
    DAY(t.fecha) AS Dia
FROM (
    SELECT DISTINCT fecha
    FROM stg.Transacciones_Silver
    WHERE fecha IS NOT NULL
) t
WHERE NOT EXISTS (
    SELECT 1 FROM dw.DimFecha f WHERE f.Fecha = t.fecha
);
GO

SELECT COUNT(*) AS DimFecha FROM dw.DimFecha;


---- MERGE para dw.FactTransaccion

MERGE dw.FactTransaccion AS tgt
USING stg.Transacciones_Silver AS src
ON tgt.id_transaccion = src.id_transaccion
WHEN MATCHED AND (
       ISNULL(tgt.id_cuenta,-1) <> ISNULL(src.id_cuenta,-1)
    OR ISNULL(tgt.FechaKey,-1)  <> CAST(CONVERT(varchar(8), src.fecha, 112) AS INT)
    OR ISNULL(tgt.tipo,'')      <> ISNULL(src.tipo,'')
    OR ISNULL(tgt.canal,'')     <> ISNULL(src.canal,'')
    OR ISNULL(tgt.monto,0)      <> ISNULL(src.monto,0)
    OR ISNULL(tgt.comision,0)   <> ISNULL(src.comision,0)
)
THEN UPDATE SET
    tgt.id_cuenta = src.id_cuenta,
    tgt.FechaKey  = CAST(CONVERT(varchar(8), src.fecha, 112) AS INT),
    tgt.tipo      = src.tipo,
    tgt.canal     = src.canal,
    tgt.monto     = src.monto,
    tgt.comision  = src.comision
WHEN NOT MATCHED BY TARGET
THEN INSERT (id_transaccion, id_cuenta, FechaKey, tipo, canal, monto, comision)
     VALUES (
        src.id_transaccion,
        src.id_cuenta,
        CAST(CONVERT(varchar(8), src.fecha, 112) AS INT),
        src.tipo,
        src.canal,
        src.monto,
        src.comision
     );
GO

SELECT COUNT(*) AS FactTransaccion FROM dw.FactTransaccion;

SELECT
    (SELECT COUNT(*) FROM dw.DimCliente) AS DimCliente,
    (SELECT COUNT(*) FROM dw.DimCuenta) AS DimCuenta,
    (SELECT COUNT(*) FROM dw.DimFecha) AS DimFecha,
    (SELECT COUNT(*) FROM dw.FactTransaccion) AS FactTransaccion;
GO
