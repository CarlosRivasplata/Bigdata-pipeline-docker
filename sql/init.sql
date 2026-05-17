CREATE TABLE IF NOT EXISTS resumen_eventos (
    evento VARCHAR(50),
    canal VARCHAR(50),
    total_eventos BIGINT,
    total_importe DOUBLE PRECISION,
    fecha_procesamiento TIMESTAMP
);

CREATE TABLE IF NOT EXISTS resumen_compras (
    canal VARCHAR(50),
    total_compras BIGINT,
    total_importe DOUBLE PRECISION,
    fecha_procesamiento TIMESTAMP
);
