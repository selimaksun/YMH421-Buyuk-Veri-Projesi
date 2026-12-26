# YMH421 Büyük Veri Analitiği – Dönem Projesi

Online Retail veri seti üzerinde Apache Spark ile beş uygulama.

| Dosya | İçerik |
|---|---|
| `1_on_isleme_mapreduce.ipynb` | Veri temizleme ve RDD ile MapReduce |
| `2_mllib_kmeans.ipynb` | MLlib K-Means ile müşteri gruplama |
| `3_streaming_kafka.ipynb` | Kafka ve Structured Streaming |
| `4_spark_sql.ipynb` | Spark SQL sorguları |
| `5_graphframes.ipynb` | GraphFrames ile ürün ağı |
| `producer.py` | Kafka'ya satış satırları gönderen veri üretici |
| `kafka_baslat.sh` | Kafka'yı başlatır, topic oluşturur |

## Sürümler
Python 3.11, Java 17, Apache Spark (PySpark) 3.5.8, Apache Kafka 4.1.2, GraphFrames 0.12.3.
Python paketleri `requirements.txt` dosyasındadır.

## Kurulum (macOS)
```bash
brew install python@3.11 openjdk@17
python3.11 -m venv .venv
.venv/bin/pip install -r requirements.txt

# Kafka
curl -LO https://archive.apache.org/dist/kafka/4.1.2/kafka_2.13-4.1.2.tgz
mkdir kafka && tar xzf kafka_2.13-4.1.2.tgz -C kafka --strip-components 1

# Veri seti
mkdir -p data
test -f data/online_retail.csv || curl -fL -o data/online_retail.csv https://raw.githubusercontent.com/databricks/Spark-The-Definitive-Guide/master/data/retail-data/all/online-retail-dataset.csv
```
Java başka bir yerdeyse Jupyter ve Kafka’yı başlatmadan önce `export JAVA_HOME="$(/usr/libexec/java_home -v 17)"` komutuyla Java 17 yolunu ayarlayın ve `"$JAVA_HOME/bin/java" -version` ile sürümü doğrulayın. Kafka betiği servis hazır olana kadar bekler; hazır değilse hata bildirir.
3 ve 5 numaralı notebook'lar ilk çalıştırmada Spark paketlerini indirir, internet gerekir.

## Çalıştırma
```bash
./kafka_baslat.sh            # sadece 3. aşama için gerekli
.venv/bin/jupyter lab
```
Notebook'lar numara sırasıyla çalıştırılmalıdır: 1. aşama temiz veriyi, 2. aşama müşteri gruplarını kaydeder.
Kafka'yı durdurmak için: `kafka/bin/kafka-server-stop.sh`

## Veri seti
Chen, D. (2015). *Online Retail*. UCI Machine Learning Repository. https://doi.org/10.24432/C5BW33
