# GUÍA RÁPIDA: FastCart - Pipeline Big Data en Tiempo Real

## ⚠️ SOLUCIÓN DE ERRORES

### Mac
- **UnicodeDecodeError:** Ejecuta `dot_clean -m .` o usa los scripts corregidos que usan `/tmp`.
- **Spark Error:** El script ya redirige el cache a `/tmp` dentro del contenedor.

### Windows
- **Scripts bloqueados:** Si PowerShell da error al ejecutar `.ps1`, usa:
  ```powershell
  Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
  ```

---

## 1. Iniciar el Proyecto (Docker Desktop Abierto)

### En Mac
1. `./iniciar-curso-mac.command`
2. `./ejecutar-productor-mac.command`
3. `./ejecutar-spark-mac.command`

### En Windows
1. `.\iniciar-curso.ps1`
2. `.\ejecutar-productor.ps1`
3. `.\ejecutar-spark.ps1`

---

## 2. Visualización en Apache Superset

1.  **Acceso:** [http://localhost:8088](http://localhost:8088) (`admin` / `admin123`)
2.  **Conexión DB:** PostgreSQL -> URI: `postgresql://admin:admin123@postgres_lab:5432/ecommerce`
3.  **Dataset:** Tabla `resumen_eventos`.
4.  **Gráfico:** Bar Chart -> Metric: `SUM(total_eventos)` -> Series: `canal`.

---

## 3. Detener los Servicios

- **Mac:** `./parar-curso-mac.command`
- **Windows:** `.\parar-curso.ps1`
