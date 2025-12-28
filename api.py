from fastapi import FastAPI
from sqlalchemy import create_engine, text
from config import TARGET_DB

app = FastAPI()

def get_engine():
    connection_string = (
        f"mysql+pymysql://{TARGET_DB['user']}:"
        f"{TARGET_DB['password']}@"
        f"{TARGET_DB['host']}:"
        f"{TARGET_DB['port']}/"
        f"{TARGET_DB['database']}"
    )
    return create_engine(connection_string)

@app.get("/ventas-por-categoria")
def ventas_por_categoria():
    engine = get_engine()

    query = text("""
        SELECT 
            p.categoria,
            SUM(v.cantidad * p.precio) AS total_ventas
        FROM ventas v
        INNER JOIN productos p ON v.id_producto = p.id_producto
        GROUP BY p.categoria
    """)

    with engine.connect() as conn:
        result = conn.execute(query).fetchall()

    data = [
        {
            "categoria": row[0],
            "total_ventas": float(row[1])
        }
        for row in result
    ]

    return data