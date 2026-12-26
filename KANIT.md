# Kaynak ve doğrulama kaydı

[Başlangıç](README.md) · [Kurulum](KURULUM.md)

26 Aralık 2026 tarihinde [MathWorks sürüm kaydı](https://github.com/matlab/matlab-mcp-server/releases/tag/v0.18.0) ve [kaynak revizyonu](https://github.com/matlab/matlab-mcp-server/commit/a5722c301b1afc59ed1739a62f043702bc7018f5) kontrol edildi. Denetim sırasında `main` ve `v0.18.0` aynı revizyona işaret ediyordu.

| Denetim | Sonuç |
| --- | --- |
| Kaynak | `a5722c301b1afc59ed1739a62f043702bc7018f5` |
| Özgün Git ağacı | `6ace60d9e5795ffb92085803aa5f0382a37c59b3` |
| Özgün README | [README.upstream.md](README.upstream.md) adıyla aynen korundu |
| Yeniden dağıtım | [MathWorks lisansı](LICENSE.md) ve [üçüncü taraf metinleri](licenses/) korundu |
| Uyarlama | Üreticinin altı GitHub Actions iş akışı dışarıda bırakıldı. Kaynak koduna müdahale edilmedi. Türkçe belgeler, benzetim ve kontroller eklendi. |

## Gerçekte sınananlar

1. **Linux x64.** Resmî sürüm dosyasının SHA-256 özeti aşağıdaki kayıtla eşleşti. `--version` çıktısı `github.com/matlab/matlab-mcp-server v0.18.0` oldu. Bu kontrol üreticinin dağıttığı dosyaya aittir. Kaynak koddan derleme yapılmadı.
2. **Yerel MCP bağlantısı.** Sunucu `--disable-telemetry=true --matlab-session-mode=new --initialize-matlab-on-startup=false` seçenekleriyle kısa süreli başlatıldı. Uzun geçici dizin yolu ilk denemede soket hatasına yol açtı. Kısa yol ile standart girdi ve çıktı üzerinden `initialize`, `notifications/initialized`, `tools/list` sırası tamamlandı. [Yanıttan alınan protokol, sürüm ve araç listesi](kanit/mcp-stdio.json) beş aracı gösteriyor. Ardından süreç kapandı. Hiçbir `tools/call` isteği gönderilmedi.
3. **MATLAB sözdizimi.** [Örnek betik](ornekler/pid_karsilastir.m) tree-sitter 0.27.0 ve tree-sitter-matlab 1.3.6 ile hata düğümü olmadan ayrıştırıldı. Bu kontrol MATLAB Code Analyzer yerine geçmez.
4. **Bağımsız sayısal kontrol.** [Python 3 betiği](kanit/pid_kontrol.py) standart kütüphaneyle çalıştırıldı. 1.201 noktada RK4 ile kapalı biçimli çözüm arasındaki en büyük mutlak fark her iki durumda da 8 × 10⁻¹⁰ değerinin altında kaldı. [Hesap çıktısını](kanit/pid-python.txt) yeniden üretmek için depo kökünde `python3 kanit/pid_kontrol.py` çalıştırın.

**Sınanmayanlar** arasında lisanslı MATLAB oturumu, MATLAB araç çağrıları, istemcilerin arayüzleri, Windows, macOS, Simulink ve gerçek donanım bulunuyor. Python deneyi yalnızca denklemleri ve beklenen değerleri kontrol ediyor.

## Model ve beklenen sonuçlar

Yay, kütle ve sönüm katsayıları normalize edilmiş bir düzenek için hareket denklemi `y'' + 2y' + y = u`. Başlangıç durumu sıfır, referans 1. Denetim girdisi `u = Kp(1-y) + Ki z - Kd y'` ve `z' = 1-y`. Türev terimi ölçülen hızdan geliyor. P için katsayılar (3, 0, 0), PID için (3, 2, 1).

Birim basamak yanıtlarını denetlemek için kullanılan kapalı çevrim transfer fonksiyonları aşağıdadır.

| Denetleyici | Y(s) / R(s) | Kalıcı konum |
| --- | --- | ---: |
| P | 3 / (s² + 2s + 4) | 0,75 |
| PID | (3s + 2) / (s³ + 3s² + 4s + 2) | 1 |

MATLAB betiği 0–12 saniye arasında her 0,01 saniyede çıktı ister ve analitik çözümlerle farkı 10⁻⁶ toleransıyla karşılaştırır. Python aynı zaman aralığında sabit 0,01 saniyelik adımlar kullanır. Tepe ve aşım örneklenmiş konumlar üzerinden hesaplanır. Aşımın referansı her iki durumda da 1’dir.

## Dosya özetleri

[GitHub sürüm API’sindeki](https://api.github.com/repos/matlab/matlab-mcp-server/releases/tags/v0.18.0) SHA-256 değerleri aşağıdadır. Yalnız Linux x64 çalıştırılabilir dosyası indirildi ve özeti yerelde hesaplandı.

| Dosya | SHA-256 |
| --- | --- |
| matlab-mcp-server-linux-x64 | `dbff8bc2a891020d78937bc7d97f36878b5a4c92d46dc65e0c967940e158cec7` |
| matlab-mcp-server-windows-x64.exe | `d7fc1d0169cdb0aab67375409c4573457d2ee87986885a4c3a1f5152a11214d6` |
| matlab-mcp-server-macos-arm64 | `d5d7d660f1e4bcdb8bf7af47ea61cf1c2338ce7d7b98ecfa6ad62428f40d7931` |
| matlab-mcp-server-macos-x64 | `0da525c1adbb2d1675f245958109114752690f961229cc145f1df3640b664bac` |

Yerel kaynak dosyalarında hesaplanan SHA-256 değerleri aşağıdadır.

| Dosya | SHA-256 |
| --- | --- |
| README.upstream.md | `51e13350972187f986077870d2dae3e6ca0ff081f12f64d12074af6f7a4a9b4e` |
| LICENSE.md | `2cb440d3a47c8ea1ea975d7b15175b87ec31173ab671d073112520d065ec4625` |
