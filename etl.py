import pandas as pd
from sqlalchemy import create_engine
from config import SOURCE_DB, TARGET_DB


def create_connection(db_config):
    connection_string = (
        f"mysql+pymysql://{db_config['user']}:"
        f"{db_config['password']}@"
        f"{db_config['host']}:"
        f"{db_config['port']}/"
        f"{db_config['database']}"
    )
    return create_engine(connection_string)


def extract_data(engine):
    clientes = pd.read_sql("SELECT * FROM clientes", engine)
    productos = pd.read_sql("SELECT * FROM productos", engine)
    ventas = pd.read_sql("SELECT * FROM ventas", engine)
    return clientes, productos, ventas


def transform_data(clientes, productos, ventas):
    ventas['fecha_venta'] = pd.to_datetime(ventas['fecha_venta'])
    ventas['cantidad'] = ventas['cantidad'].fillna(0)
    return clientes, productos, ventas


def load_data(engine, clientes, productos, ventas):
    clientes.to_sql("clientes", engine, if_exists="replace", index=False)
    productos.to_sql("productos", engine, if_exists="replace", index=False)
    ventas.to_sql("ventas", engine, if_exists="replace", index=False)


def main():
    source_engine = create_connection(SOURCE_DB)
    target_engine = create_connection(TARGET_DB)

    clientes, productos, ventas = extract_data(source_engine)
    clientes, productos, ventas = transform_data(clientes, productos, ventas)
    load_data(target_engine, clientes, productos, ventas)

    print("ETL ejecutado correctamente")


if __name__ == "__main__":
    main()