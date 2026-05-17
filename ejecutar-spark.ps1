Set-Location $PSScriptRoot

Write-Host "🚀 Iniciando Spark Streaming Job en Windows..." -ForegroundColor Cyan

# Usamos la ruta completa /opt/spark/bin/spark-submit
# Y configuramos el cache en /tmp dentro del contenedor para evitar errores de permisos
docker exec -it spark_lab /opt/spark/bin/spark-submit `
  --conf "spark.driver.extraJavaOptions=-Divy.cache.dir=/tmp/.ivy2/cache -Divy.home=/tmp/.ivy2" `
  --packages org.apache.spark:spark-sql-kafka-0-10_2.12:3.5.5,org.postgresql:postgresql:42.7.4 `
  /app/spark_job.py
