#!/bin/bash
# Yerel Kafka'yı başlatır ve "siparisler" konusunu oluşturur.
set -e

# Java 17'yi bul: önce JAVA_HOME, sonra Homebrew (Apple Silicon / Intel), sonra macOS'a kurulu Java
java17=""
for yol in "${JAVA_HOME:-}" /opt/homebrew/opt/openjdk@17 /usr/local/opt/openjdk@17 "$(/usr/libexec/java_home -v 17 2>/dev/null)"; do
    if "$yol/bin/java" -version 2>&1 | grep -q 'version "17'; then
        java17="$yol"
        break
    fi
done
if [ -z "$java17" ]; then
    echo "Java 17 bulunamadı. JAVA_HOME değişkenini Java 17 konumuna ayarlayın." >&2
    exit 1
fi
export JAVA_HOME="$java17"
export KAFKA_OPTS="-Duser.language=en"   # Türkçe sistem dilinde i/İ dönüşümü Kafka'yı bozuyor
cd "$(dirname "$0")/kafka" || { echo "kafka/ bulunamadı; README'deki kurulum adımını izleyin." >&2; exit 1; }

kontrol_ayarlari=$(mktemp "${TMPDIR:-/tmp}/ymh-kafka.XXXXXX")
trap 'rm -f "$kontrol_ayarlari"' EXIT
printf "request.timeout.ms=2000\ndefault.api.timeout.ms=3000\n" > "$kontrol_ayarlari"

bin/kafka-storage.sh format --standalone --ignore-formatted -t Srn7UUrzR4eQLsxWIHRdFg -c config/server.properties
if ! bin/kafka-topics.sh --list --bootstrap-server localhost:9092 --command-config "$kontrol_ayarlari" >/dev/null 2>&1; then
    bin/kafka-server-start.sh -daemon config/server.properties
fi
hazir=0
for i in {1..30}; do
    if bin/kafka-topics.sh --list --bootstrap-server localhost:9092 --command-config "$kontrol_ayarlari" >/dev/null 2>&1; then
        hazir=1
        break
    fi
    sleep 1
done
if [ "$hazir" -ne 1 ]; then
    echo "Kafka hazır olmadı; kafka/logs ve 9092 portunu kontrol edin." >&2
    exit 1
fi
bin/kafka-topics.sh --create --if-not-exists --topic siparisler --bootstrap-server localhost:9092
