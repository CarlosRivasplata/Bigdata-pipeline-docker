@echo off
cd /d %~dp0
docker exec -it spark_lab spark-submit --packages org.apache.spark:spark-sql-kafka-0-10_2.12:3.5.5,org.postgresql:postgresql:42.7.4 /app/spark_job.py
pause
