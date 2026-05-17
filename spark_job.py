from pyspark.sql import SparkSession
from pyspark.sql.functions import from_json, col, count, sum as spark_sum, current_timestamp
from pyspark.sql.types import StructType, StructField, StringType, IntegerType, DoubleType

spark = (
    SparkSession.builder
    .appName("FastCartEcommerceStreaming")
    .getOrCreate()
)
spark.sparkContext.setLogLevel("WARN")

schema = StructType([
    StructField("user_id", IntegerType()),
    StructField("evento", StringType()),
    StructField("canal", StringType()),
    StructField("producto", StringType()),
    StructField("importe", DoubleType()),
    StructField("timestamp", StringType()),
])

raw_df = (
    spark.readStream
    .format("kafka")
    .option("kafka.bootstrap.servers", "kafka:9092")
    .option("subscribe", "eventos_web")
    .option("startingOffsets", "latest")
    .load()
)

eventos = (
    raw_df.selectExpr("CAST(value AS STRING) AS value")
    .select(from_json(col("value"), schema).alias("data"))
    .select("data.*")
)

resumen_eventos = (
    eventos.groupBy("evento", "canal")
    .agg(
        count("*").alias("total_eventos"),
        spark_sum("importe").alias("total_importe"),
    )
    .withColumn("fecha_procesamiento", current_timestamp())
)

resumen_compras = (
    eventos.filter(col("evento") == "compra")
    .groupBy("canal")
    .agg(
        count("*").alias("total_compras"),
        spark_sum("importe").alias("total_importe"),
    )
    .withColumn("fecha_procesamiento", current_timestamp())
)

JDBC_OPTIONS = {
    "url": "jdbc:postgresql://postgres_lab:5432/ecommerce",
    "user": "admin",
    "password": "admin123",
    "driver": "org.postgresql.Driver",
}


def escribir_postgres(batch_df, table_name: str) -> None:
    if batch_df.rdd.isEmpty():
        return
    (
        batch_df.write
        .format("jdbc")
        .options(**JDBC_OPTIONS)
        .option("dbtable", table_name)
        .mode("overwrite")
        .save()
    )


def guardar_resumen_eventos(batch_df, batch_id):
    escribir_postgres(batch_df, "resumen_eventos")


def guardar_resumen_compras(batch_df, batch_id):
    escribir_postgres(batch_df, "resumen_compras")

query_eventos = (
    resumen_eventos.writeStream
    .foreachBatch(guardar_resumen_eventos)
    .outputMode("complete")
    .option("checkpointLocation", "/tmp/checkpoints/fastcart_resumen_eventos")
    .trigger(processingTime="10 seconds")
    .start()
)

query_compras = (
    resumen_compras.writeStream
    .foreachBatch(guardar_resumen_compras)
    .outputMode("complete")
    .option("checkpointLocation", "/tmp/checkpoints/fastcart_resumen_compras")
    .trigger(processingTime="10 seconds")
    .start()
)

spark.streams.awaitAnyTermination()
