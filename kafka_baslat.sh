#!/bin/bash
# Kafka'yı yerelde başlatır ve "siparisler" topic'ini oluşturur. Durdurmak için: kafka/bin/kafka-server-stop.sh
export JAVA_HOME=/opt/homebrew/opt/openjdk@17
export KAFKA_OPTS="-Duser.language=en"   # Türkçe sistem dilinde i/İ dönüşümü Kafka'yı bozuyor
cd "$(dirname "$0")/kafka"

# İlk çalıştırmada depolama alanını hazırla
bin/kafka-storage.sh format --standalone --ignore-formatted -t Srn7UUrzR4eQLsxWIHRdFg -c config/server.properties

bin/kafka-server-start.sh -daemon config/server.properties
sleep 5
bin/kafka-topics.sh --create --if-not-exists --topic siparisler --bootstrap-server localhost:9092
