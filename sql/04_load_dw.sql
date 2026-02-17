use BankDW;
Go

Select * From stg.Clientes_Silver;
Select * From dw.DimCliente;

--- Cargar DimCliente

Insert into dw.DimCliente (id_cliente, nombre, fecha_registro, segmento, pais)
Select s.id_cliente, s.nombre, s.fecha_registro, s.segmento, s.pais
From stg.Clientes_Silver s
Where not exists (
	Select 1
	From dw.DimCliente d
	Where d.id_cliente = s.id_cliente
);
Go

Select Count(*) As DimCliente From dw.DimCliente;

---- Cargar DimCuentas

Select * From stg.Cuentas_Silver;
Select * From dw.DimCuenta;

Insert into dw.DimCuenta (id_cuenta, id_cliente, tipo_cuenta, fecha_apertura, saldo_actual)
Select c.id_cuenta, c.id_cliente, c.tipo_cuenta, c.fecha_apertura, c.saldo_actual
From stg.Cuentas_Silver c
Where not exists (
	Select 1
	From dw.DimCuenta dc
	Where dc.id_cuenta = c.id_cuenta
);
Go

Select Count(*) As DimCuenta from dw.DimCuenta;


--- Cargar DimFecha

Select * From dw.DimFecha;

Insert into dw.DimFecha (FechaKey,Fecha, Anio, Mes, Dia)
Select 
	CAST(CONVERT(varchar(8), t.fecha, 112) As int) as FechaKey,
	t.fecha as Fecha,
	Year(t.fecha) as Anio,
	Month(t.fecha) as Mes,
	Day(t.fecha) as Dia
From (
	Select Distinct fecha
	From stg.Transacciones_Silver
	Where fecha is not null
) t
Where not exists (
	Select 1
	From dw.DimFecha f
	Where f.Fecha = t.fecha
);
Go

SELECT COUNT(*) AS DimFecha FROM dw.DimFecha;
GO


---- Cargar FactTransaccion

Select * From stg.Transacciones_Silver;
Select * From dw.FactTransaccion;


Insert into dw.FactTransaccion (id_transaccion, id_cuenta, FechaKey, tipo, canal, monto, comision)
select 
	t.id_transaccion, t.id_cuenta, 
	CAST(CONVERT(varchar(8), t.fecha, 112) as int) as FechaKey,
	t.tipo, t.canal, t.monto, t.comision
from stg.Transacciones_Silver t
Where not exists (
	Select 1
	From dw.FactTransaccion f
	Where f.id_transaccion = t.id_transaccion
);
Go

SELECT COUNT(*) AS FactTransaccion FROM dw.FactTransaccion;
GO

-----
-- Validación final
SELECT
    (SELECT COUNT(*) FROM dw.DimCliente) AS DimCliente,
    (SELECT COUNT(*) FROM dw.DimCuenta) AS DimCuenta,
    (SELECT COUNT(*) FROM dw.DimFecha) AS DimFecha,
    (SELECT COUNT(*) FROM dw.FactTransaccion) AS FactTransaccion;
GO

