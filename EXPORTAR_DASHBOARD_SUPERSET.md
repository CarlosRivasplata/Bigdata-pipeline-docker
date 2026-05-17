# Exportación de Dashboards en Apache Superset usando Docker

## Objetivo

Este procedimiento permite exportar dashboards, charts, datasets y configuraciones completas de Apache Superset en un archivo `.zip`.

El archivo generado sirve para:

- Crear respaldos del entorno BI.
- Migrar dashboards entre servidores.
- Compartir configuraciones.
- Versionar dashboards en GitHub.
- Recuperar visualizaciones en caso de fallo.

---

# 1. Verificar el nombre del contenedor Docker

Primero debemos identificar el nombre exacto del contenedor donde se ejecuta Apache Superset.

Ejecutar:

```bash
docker ps
```

Salida esperada:

```bash
CONTAINER ID   IMAGE                    NAMES
391c465c2322   apache/superset:latest   superset_lab
```

En este caso, el contenedor se llama:

```bash
superset_lab
```

---

# 2. Exportar dashboards desde Superset

Ejecutar el siguiente comando:

```bash
docker exec -it superset_lab superset export-dashboards -f /app/dashboard_export.zip
```

## Explicación del comando

| Elemento | Descripción |
|---|---|
| docker exec | Ejecuta comandos dentro de un contenedor Docker |
| -it | Modo interactivo |
| superset_lab | Nombre del contenedor de Superset |
| superset export-dashboards | Comando interno de Superset para exportar dashboards |
| -f | Indica el archivo de salida |
| /app/dashboard_export.zip | Ruta interna donde se guardará el ZIP |

---

# 3. Copiar el archivo ZIP al ordenador local

Una vez generado el archivo dentro del contenedor, debemos copiarlo a macOS.

Ejecutar:

```bash
docker cp superset_lab:/app/dashboard_export.zip .
```

## Explicación del comando

| Elemento | Descripción |
|---|---|
| docker cp | Copia archivos entre Docker y el sistema local |
| superset_lab:/app/dashboard_export.zip | Ruta del archivo dentro del contenedor |
| . | Copiar en la carpeta actual del proyecto |

---

# 4. Verificar la exportación

Después de ejecutar el comando anterior, debe aparecer:

```bash
dashboard_export.zip
```

en la carpeta actual del proyecto.

Verificar usando:

```bash
ls
```

---

# 5. Contenido del archivo ZIP

El archivo exportado puede incluir:

- Dashboards
- Charts
- Datasets
- Layouts
- Configuraciones YAML/JSON
- Filtros
- Metadatos BI

---

# 6. Importar dashboards posteriormente

Para restaurar dashboards en otro entorno:

```bash
docker exec -it superset_lab superset import-dashboards -p /app/dashboard_export.zip
```

---

# 7. Recomendaciones

## Eliminar archivos ocultos macOS

macOS puede generar archivos ocultos `._*`.

Eliminar usando:

```bash
find . -name '._*' -delete
```

---

## Buenas prácticas

- Versionar dashboards en GitHub.
- Mantener backups periódicos.
- Exportar dashboards antes de modificar configuraciones críticas.
- Documentar datasets y métricas utilizadas.

---

# 8. Arquitectura utilizada

Tecnologías integradas en el proyecto:

- Apache Superset
- Apache Spark
- Apache Kafka
- PostgreSQL
- Docker
- Docker Compose

---

# 9. Resultado esperado

Al finalizar el procedimiento se obtiene:

```bash
dashboard_export.zip
```

Este archivo permite migrar o restaurar el entorno de visualización BI completo.
