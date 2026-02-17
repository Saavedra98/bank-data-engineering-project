# 🏦 Bank Data Engineering Project

Proyecto de Ingeniería de Datos End-to-End implementando arquitectura Medallion (Bronze → Silver → Gold) utilizando Python, SQL Server y modelo estrella.

---

## 📌 Objetivo

Simular un entorno bancario real donde se construye un Data Warehouse desde cero:

- Generación de datos transaccionales
- Limpieza y validación (Data Quality)
- Modelo dimensional (Star Schema)
- Construcción de Data Marts para análisis

---

## 🏗 Arquitectura

Bronze → Silver → Staging → Data Warehouse → Mart

### 🔹 Bronze
Datos crudos generados en CSV:
- clientes.csv
- cuentas.csv
- transacciones.csv

### 🔹 Silver
Datos limpios y validados:
- Eliminación de duplicados
- Normalización de strings
- Conversión de tipos
- Integridad referencial
- Filtrado de datos inválidos

### 🔹 Staging (SQL Server)
Tablas espejo para carga controlada:
- stg.Clientes_Silver
- stg.Cuentas_Silver
- stg.Transacciones_Silver

### 🔹 Data Warehouse (Modelo Estrella)

Dimensiones:
- dw.DimCliente (5000 registros)
- dw.DimCuenta (8000 registros)
- dw.DimFecha (731 días)

Hechos:
- dw.FactTransaccion (100000 registros)

### 🔹 Mart (Vistas Analíticas)

- mart.vw_kpi_mensual
- mart.vw_kpi_canal
- mart.vw_top_clientes_monto

---

## 📊 KPIs Implementados

- Total de transacciones por mes
- Total de monto y comisiones
- Ticket promedio por canal
- Top 20 clientes por volumen de transacciones
- Segmentación por tipo de cliente

---

## 🛠 Stack Tecnológico

- Python (Pandas)
- SQL Server
- Modelo Estrella (Star Schema)
- Arquitectura Medallion
- VSCode + SSMS

---

## 📂 Estructura del Proyecto


---

## 🚀 Cómo ejecutar el proyecto

1️⃣ Ejecutar:
- `01_create_database.sql`
- `02_create_staging_tables.sql`
- `03_create_dw_tables.sql`

2️⃣ Cargar datos Silver a staging (Import Wizard o BULK INSERT)

3️⃣ Ejecutar:
- `04_load_dw.sql`

4️⃣ Ejecutar:
- `05_create_marts.sql`

---

## 🧠 Aprendizajes Clave

- Diseño de arquitectura Medallion
- Modelado dimensional
- Integridad referencial en Data Lake
- Separación de Staging y DW
- Construcción de Data Marts
- Versionamiento de scripts SQL

---

## 📈 Escalabilidad (Mejoras Futuras)

- Implementación de cargas incrementales con MERGE
- Automatización con Airflow
- Integración con Power BI
- Migración a entorno Cloud (Azure / AWS)

---

## 👨‍💻 Autor

Cristhian Saavedra  
Data Engineer Jr
