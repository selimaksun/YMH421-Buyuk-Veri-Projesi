# YMH421 çalıştırma doğrulaması

| Aşama | Çalıştırma durumu | Sonuç |
|---|---|---|
| 1. Ön işleme + MapReduce | Başarılı | Jupyter’da tüm hücreler çalıştı. 541.909 ham, 388.424 temiz kayıt ve Parquet çıktısı oluştu. RDD ve DataFrame toplamı önceki sonuçla aynı: 8.351.253,91 £. 8.872 iptalin 2.770’i eşleşti. |
| 2. MLlib | Başarılı | RFM ve özellik dönüşümleri çalıştı. 4.324 müşteri dört kümeye ayrıldı (686, 1.190, 809, 1.639). Parquet ve grafik oluştu. Silhouette k=2 için 0,624 ve k=4 için 0,504. k=3 için önceki kayıt 0,509, son doğrulama çıktısı 0,504. Kayıtlı küme büyüklüklerinde küçük farklar var. |
| 3. Streaming | Başarılı | İlk denemede broker erişilemedi. Tekrarda Spark, ilerleme kaydındaki micro-batch’lerde 895 girdi satırı işledi. Pencere tablosunun satır sayıları 2, 2, 3, 4, 5 oldu. Büyük satış tablosu 10 sonuç gösterdi. `producer.wait(timeout=70)` ve iki sorgunun durdurulması hatasız tamamlandı. |
| 4. Spark SQL | Başarılı | Altı sorgu çalıştı. JOIN öncesi ve sonrası 388.424 satış satırı, 4.324 benzersiz segment müşterisi ve sıfır eşleşmeyen satış satırı görüldü. Segment payları yeni kümelerle birlikte biraz değişti. |
| 5. GraphFrames | Başarılı | 100 ortak fatura eşiğinde 477 düğüm ve 1.549 kenar oluştu. Degree, PageRank, Connected Components ve grafik çalıştı. En büyük bileşen 292 düğümle önceki sonuçla uyumlu. |

- **Bulunan hata.** İlk Streaming denemesinde broker artık 9092’de dinlemiyordu. `server.log` son başarılı açılışı gösteriyor. Sonrasında kapanış kaydı veya ölümcül hata bulunmadığı için sürecin neden sona erdiği kesinleştirilemedi.
- **Minimum düzeltme.** Tekrar denemesinde Kafka ön planda çalışan bir süreç olarak notebook’la aynı test oturumuna alındı. Proje kodu ve kayıtlı notebook çıktıları önceki ZIP ile aynı.
- **Sınırlamalar.** Bazı kısmi ve farklı kodlu iadeler eşleşmiyor. Buna 38.970 £ tutarlı kayıt da dahil. Hesaplanan tutarı kesin net satış olarak kullanmayın. Dört küme daha ayrıntılı iş segmentleri için seçiliyor. Akışın `latest` ve geçici checkpoint ayarları kesinti sırasında gelen mesajların yeniden işlenmesini garanti etmiyor.
- **Sunum öncesi.** Jupyter’ı Java 17 ortamında başlatın. Streaming’den önce Kafka’nın çalıştığını ve `siparisler` konusunun hazır olduğunu kontrol edin. Spark-Kafka ve GraphFrames paketlerini ilk açılışta indirmek gerekebileceği için gösterimden önce hazır edin.
