from kafka import KafkaProducer
import json
import random
import time
import argparse
from datetime import datetime

EVENTOS = ["visita", "click", "carrito", "compra"]
CANALES = ["seo", "ads", "email", "social"]
PRODUCTOS = ["laptop", "mouse", "teclado", "monitor", "smartphone", "auriculares"]


def crear_evento() -> dict:
    evento = random.choices(EVENTOS, weights=[45, 30, 15, 10], k=1)[0]
    return {
        "user_id": random.randint(1, 250),
        "evento": evento,
        "canal": random.choice(CANALES),
        "producto": random.choice(PRODUCTOS),
        "importe": round(random.uniform(10, 350), 2) if evento == "compra" else 0.0,
        "timestamp": datetime.now().isoformat(timespec="seconds"),
    }


def main() -> None:
    parser = argparse.ArgumentParser(description="Productor Kafka para FastCart")
    parser.add_argument("--bootstrap", default="localhost:29092")
    parser.add_argument("--topic", default="eventos_web")
    parser.add_argument("--sleep", type=float, default=1.0)
    args = parser.parse_args()

    producer = KafkaProducer(
        bootstrap_servers=args.bootstrap,
        value_serializer=lambda v: json.dumps(v, ensure_ascii=False).encode("utf-8"),
        retries=5,
    )

    print(f"Enviando eventos a Kafka: topic={args.topic}, bootstrap={args.bootstrap}")
    print("Detén el productor con CTRL + C.\n")

    try:
        while True:
            data = crear_evento()
            producer.send(args.topic, data)
            producer.flush()
            print("Evento enviado:", data)
            time.sleep(args.sleep)
    except KeyboardInterrupt:
        print("\nProductor detenido correctamente.")
    finally:
        producer.close()


if __name__ == "__main__":
    main()
