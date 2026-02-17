# Arquitectura del Proyecto

Bronze → Silver → Staging → Data Warehouse → Mart

## Flujo

1. Generación de datos (Python)
2. Limpieza y validación (Silver)
3. Carga a SQL Server (Staging)
4. Modelo dimensional (DW)
5. Vistas analíticas (Mart)
6. Carga incremental con MERGE

## Componentes

- Python (Data generation + cleaning)
- SQL Server (DW + Mart)
- Modelo Estrella
- Carga incremental idempotente
