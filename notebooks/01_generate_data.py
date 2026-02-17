import os
import random
from datetime import datetime, timedelta
import pandas as pd
import numpy as np

BASE_DIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
BRONZE = os.path.join(BASE_DIR, "data", "bronze")

random.seed(42)
np.random.seed(42)

def ensure_dir(path: str):
    os.makedirs(path, exist_ok=True)

def daterange(start_date, end_date, n):
    delta = (end_date - start_date).days
    days = np.random.randint(0, delta + 1, size=n)
    return [start_date + timedelta(days=int(d)) for d in days]

def main():
    # Params (ajustables)
    n_clientes = 5000
    n_cuentas = 8000
    n_trans = 100000

    today = datetime.today().date()
    start_date = today - timedelta(days=365 * 2)

    # --- Clientes ---
    segmentos = ["Retail", "Pyme", "Premium"]
    paises = ["PE", "CL", "CO", "MX"]
    clientes = pd.DataFrame({
        "id_cliente": np.arange(1, n_clientes + 1),
        "nombre": [f"Cliente_{i:05d}" for i in range(1, n_clientes + 1)],
        "fecha_registro": pd.to_datetime(daterange(start_date, today, n_clientes)),
        "segmento": np.random.choice(segmentos, size=n_clientes, p=[0.75, 0.2, 0.05]),
        "pais": np.random.choice(paises, size=n_clientes, p=[0.7, 0.1, 0.1, 0.1])
    })

    # --- Cuentas ---
    tipos_cuenta = ["Ahorros", "Corriente"]
    cuentas = pd.DataFrame({
        "id_cuenta": np.arange(1, n_cuentas + 1),
        "id_cliente": np.random.choice(clientes["id_cliente"], size=n_cuentas),
        "tipo_cuenta": np.random.choice(tipos_cuenta, size=n_cuentas, p=[0.65, 0.35]),
        "fecha_apertura": pd.to_datetime(daterange(start_date, today, n_cuentas)),
        "saldo_actual": np.round(np.random.lognormal(mean=7.2, sigma=0.7, size=n_cuentas), 2)
    })

    # --- Transacciones ---
    canales = ["Web", "App", "Agencia", "ATM"]
    tipos = ["Debito", "Credito"]

    # id_cuenta aleatorio
    id_cuenta = np.random.choice(cuentas["id_cuenta"], size=n_trans)

    # montos: débito más frecuente, crédito menos frecuente
    tipo = np.random.choice(tipos, size=n_trans, p=[0.7, 0.3])
    monto = np.where(
        tipo == "Debito",
        np.round(np.random.lognormal(mean=4.2, sigma=0.8, size=n_trans), 2),
        np.round(np.random.lognormal(mean=4.6, sigma=0.9, size=n_trans), 2)
    )

    canal = np.random.choice(canales, size=n_trans, p=[0.35, 0.4, 0.15, 0.10])

    # comisión: % pequeño dependiendo del canal
    fee_rate = np.where(canal == "Agencia", 0.012,
               np.where(canal == "ATM", 0.010,
               np.where(canal == "Web", 0.008, 0.006)))
    comision = np.round(monto * fee_rate, 2)

    fechas = pd.to_datetime(daterange(start_date, today, n_trans))

    transacciones = pd.DataFrame({
        "id_transaccion": np.arange(1, n_trans + 1),
        "id_cuenta": id_cuenta,
        "fecha": fechas,
        "tipo": tipo,
        "monto": monto,
        "canal": canal,
        "comision": comision
    })

    # --- Guardar en Bronze ---
    out_clientes = os.path.join(BRONZE, "clientes")
    out_cuentas = os.path.join(BRONZE, "cuentas")
    out_trans = os.path.join(BRONZE, "transacciones")

    ensure_dir(out_clientes)
    ensure_dir(out_cuentas)
    ensure_dir(out_trans)

    clientes.to_csv(os.path.join(out_clientes, "clientes.csv"), index=False)
    cuentas.to_csv(os.path.join(out_cuentas, "cuentas.csv"), index=False)
    transacciones.to_csv(os.path.join(out_trans, "transacciones.csv"), index=False)

    print("✅ Data generada en Bronze:")
    print(" -", os.path.join(out_clientes, "clientes.csv"))
    print(" -", os.path.join(out_cuentas, "cuentas.csv"))
    print(" -", os.path.join(out_trans, "transacciones.csv"))

if __name__ == "__main__":
    main()
