use BankDW;


SELECT
    (SELECT COUNT(*) FROM dw.DimCliente) AS DimCliente,
    (SELECT COUNT(*) FROM dw.DimCuenta) AS DimCuenta,
    (SELECT COUNT(*) FROM dw.DimFecha) AS DimFecha,
    (SELECT COUNT(*) FROM dw.FactTransaccion) AS FactTransaccion;
GO


/*------------- Vistas -------------*/

create or alter view mart.vw_kpi_mensual as
Select df.Anio, df.Mes, COUNT(ft.id_transaccion) as total_transacciones, SUM(ft.monto) as total_monto, SUM(ft.comision) as total_comision
From dw.FactTransaccion ft
inner join dw.DimFecha df on df.FechaKey = ft.FechaKey
group by df.Anio, df.Mes;


create or alter view mart.vw_kpi_canal as
Select ft.canal, 
	COUNT(ft.id_transaccion) as total_transacciones,
	SUM(ft.monto) as total_monto, 
	SUM(ft.comision) as total_comision,
	SUM(ft.monto) / NULLIF(COUNT(ft.id_transaccion), 0) AS ticket_promedio
From dw.FactTransaccion ft
group by ft.canal;


create or alter view mart.vw_top_clientes_monto as
Select top 20 cl.id_cliente, cl.nombre, cl.segmento, SUM(ft.monto) as total_monto, COUNT(ft.id_transaccion) as total_transacciones
From dw.FactTransaccion ft
inner join dw.DimCuenta cu on cu.id_cuenta = ft.id_cuenta
inner join dw.DimCliente cl on cl.id_cliente = cu.id_cliente
group by cl.id_cliente, cl.nombre, cl.segmento
order by Total_Monto desc;



/*Validaciones*/

SELECT TOP 10 * FROM mart.vw_kpi_mensual ORDER BY Anio DESC, Mes DESC;
SELECT TOP 10 * FROM mart.vw_kpi_canal ORDER BY total_monto DESC;
SELECT TOP 10 * FROM mart.vw_top_clientes_monto;




