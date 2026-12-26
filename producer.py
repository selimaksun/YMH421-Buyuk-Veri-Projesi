"""Online Retail satırlarını canlı satış gibi Kafka'ya gönderir (saniyede yaklaşık 20 mesaj)."""
import csv
import json
import signal
import sys
import time
from datetime import datetime

from kafka import KafkaProducer


def gonderim_hatasi(hata):
    print(f"Kafka gönderim hatası: {hata}", file=sys.stderr, flush=True)


def durdur(_sinyal, _kare):
    raise KeyboardInterrupt


signal.signal(signal.SIGTERM, durdur)
producer = None
try:
    producer = KafkaProducer(
        bootstrap_servers="localhost:9092",
        value_serializer=lambda siparis: json.dumps(siparis).encode("utf-8"),
        request_timeout_ms=10000,
    )
    with open("data/online_retail.csv", encoding="utf-8", newline="") as dosya:
        for satir in csv.DictReader(dosya):
            siparis = {
                "fatura": satir["InvoiceNo"],
                "urun": satir["Description"],
                "adet": int(satir["Quantity"]),
                "fiyat": float(satir["UnitPrice"]),
                "ulke": satir["Country"],
                "zaman": datetime.now().isoformat(),
            }
            producer.send("siparisler", siparis).add_errback(gonderim_hatasi)
            time.sleep(0.05)
except KeyboardInterrupt:
    print("Producer durduruluyor.", flush=True)
except Exception as hata:
    print(f"Producer hatası: {hata}", file=sys.stderr, flush=True)
    sys.exit(1)
finally:
    if producer is not None:
        producer.flush(timeout=30)
        producer.close(timeout=30)
