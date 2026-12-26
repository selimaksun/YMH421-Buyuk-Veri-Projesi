"""Online Retail satırlarını (ürün kalemlerini) canlı satış gibi Kafka'ya gönderir (saniyede yaklaşık 20 mesaj)."""
import csv
import json
import time
from datetime import datetime

from kafka import KafkaProducer

producer = KafkaProducer(
    bootstrap_servers="localhost:9092",
    value_serializer=lambda siparis: json.dumps(siparis).encode("utf-8"),
)

with open("data/online_retail.csv", encoding="utf-8") as dosya:
    for satir in csv.DictReader(dosya):
        siparis = {
            "fatura": satir["InvoiceNo"],
            "urun": satir["Description"],
            "adet": int(satir["Quantity"]),
            "fiyat": float(satir["UnitPrice"]),
            "ulke": satir["Country"],
            "zaman": datetime.now().isoformat(),
        }
        producer.send("siparisler", siparis)
        time.sleep(0.05)
