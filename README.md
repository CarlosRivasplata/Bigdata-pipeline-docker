# FastCart — Pipeline Big Data en Tiempo Real con Kafka, Spark, Postgres y Superset

Este proyecto implementa un escenario de monitoreo de ventas e-commerce en tiempo real. El flujo simula eventos web, los publica en Kafka, los procesa con Spark Structured Streaming, los almacena en Postgres y los visualiza en Apache Superset.

## Arquitectura

```text
producer.py → Kafka eventos_web → Spark Streaming → Postgres → Superset
```

## Solución de Errores

### 🍎 En Mac (Pendrive / Disco Externo)
- **UnicodeDecodeError:** El script limpia archivos `._` y usa `/tmp/venv_proyecto_kafka` para el entorno virtual.
- **Spark Ivy Cache:** Se redirige el cache a `/tmp` dentro del contenedor para evitar errores de permisos.
- **Superset Driver:** Se configuró `user: root` y `PYTHONPATH` corregido en `docker-compose.yml`.

### 🪟 En Windows (PowerShell)
- **Execution Policy:** Si PowerShell bloquea los scripts `.ps1`, ejecuta este comando una vez:
  ```powershell
  Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
  ```

---

## Uso en Mac
1. `chmod +x *.command` (solo la primera vez).
2. `./iniciar-curso-mac.command`
3. `./ejecutar-productor-mac.command` (en terminal nueva).
4. `./ejecutar-spark-mac.command` (en terminal nueva).

## Uso en Windows
1. `.\iniciar-curso.ps1`
2. `.\ejecutar-productor.ps1` (en terminal nueva).
3. `.\ejecutar-spark.ps1` (en terminal nueva).

---

## Visualización en Apache Superset

1. **Acceso:** [http://localhost:8088](http://localhost:8088) (`admin` / `admin123`)
2. **Conectar DB:**
   - **Database:** PostgreSQL
   - **SQLAlchemy URI:** `postgresql://admin:admin123@postgres_lab:5432/ecommerce`
3. **Dataset:** Tabla `resumen_eventos`.
4. **Gráfico:** Bar Chart -> Metric: `SUM(total_eventos)` -> Series: `canal`.
