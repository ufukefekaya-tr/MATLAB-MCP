# MATLAB MCP Server • Türkçe kullanım rehberi

[Kurulum](KURULUM.md) · [PID örneği](ornekler/pid_karsilastir.m) · [Doğrulama kayıtları](KANIT.md) · [Özgün İngilizce README](README.upstream.md)

MathWorks’ün [MATLAB MCP Server v0.18.0](https://github.com/matlab/matlab-mcp-server/tree/v0.18.0) yazılımı, MCP destekli bir istemci üzerinden yerel MATLAB oturumunda kod incelemeye, betik çalıştırmaya ve test sonuçlarını almaya olanak tanır. Bu bağımsız Türkçe paket özgün kaynak kodunu, kurulum adımlarını ve bir kontrol sistemi örneğini içerir.

## Öğrenciler için ücretsiz erişim

Üniversitenizin kampüs lisansı sizi kapsıyorsa MATLAB’ı bilgisayarınıza ayrıca ücret ödemeden kurabilirsiniz. [Öğrenci hesabıyla erişim ve kurulum adımlarını izleyin](OGRENCI_LISANSI.md).

Ücretsiz MATLAB Online Basic ile PID betiğini tarayıcıda ayda 20 saate kadar deneyebilirsiniz. Bu depodaki MCP sunucusu için bilgisayarınızda lisanslı MATLAB R2021a veya daha yeni bir sürüm gerekir.

## Bir PID denetleyicinin bedeli ne kadar aşım?

Hedef konumu 1 olan basit bir sistem düşünün. Yalnızca oransal denetimle (P) konum 0,75’e yaklaşıyor. İntegral ve türev terimleri devreye girdiğinde (PID) kalıcı hata sıfıra yaklaşıyor, ancak konum önce 1,1645’e kadar çıkıyor. Mekanik sınır 1,10 olsaydı bu ayar sınırı aşardı.

| Benzetim | 12. saniyedeki konum | En yüksek konum | Tepe zamanı | Hedefe göre aşım |
| --- | ---: | ---: | ---: | ---: |
| P | 0,749999 | 0,872272 | 1,81 s | %0 |
| PID | 0,999999 | 1,164483 | 2,50 s | %16,45 |

Değerler [bağımsız Python hesabından](kanit/pid-python.txt) gelir. MATLAB betiğinin sözdizimi denetlendi. MATLAB’da çalıştırma ve fiziksel sistem testi yapılmadı. 1,10 sınırı yalnızca örneği yorumlamak için seçildi.

### Kendi bilgisayarınızda deneyin

1. [Kurulum rehberindeki](KURULUM.md) adımlarla sunucuyu bağlayın. Deneme klasörüne yalnızca [pid_karsilastir.m](ornekler/pid_karsilastir.m) dosyasını kopyalayın.
2. İstemcide şu isteği kullanın. Dosya yolunu bilgisayarınıza göre değiştirin.

   > Önce detect_matlab_toolboxes ile sürümü göster. Ardından C:\MCP\deneme\pid_karsilastir.m dosyasını check_matlab_code ile incele. Uyarıları özetle ve çalıştırmadan önce onayımı bekle. Onay verdiğimde yalnız bu betiği run_matlab_file ile çalıştır. P ve PID için tepeyi, tepe zamanını ve 12. saniyedeki hatayı karşılaştır. Hangi ayar 1,10 sınırını aşar? Dosyaları değiştirme.

3. MATLAB komut penceresinden de aynı klasörde `pid_karsilastir` komutunu çalıştırabilirsiniz. Yanıt eğrilerini görmek için betikten sonra aşağıdaki komutları girin.

```matlab
plot(t, y, 'LineWidth', 1.5)
grid on
xlabel('Zaman (s)')
ylabel('Konum')
legend('P', 'PID')
yline(1, '--', 'Hedef')
yline(1.10, ':', 'Örnek sınır')
```

Betiğin kullandığı `ode45` temel MATLAB’da bulunur. Bu örnek Control System Toolbox veya Simulink çağırmaz. Katsayılar yalnızca verilen model içindir. Doyum, algılayıcı gürültüsü ve gecikme modele dahil edilmedi.

## Kaynak ve kullanım koşulları

Copyright 2025-2026 The MathWorks, Inc. Kaynak kodu ve türevleri yalnızca MathWorks ürünleri ve hizmetleriyle birlikte kullanılabilir. Sunucuyu birden fazla kullanıcı arasında paylaşmayın. MATLAB lisansınızı ayrıca sağlamanız gerekir. [LICENSE.md](LICENSE.md), [üçüncü taraf lisansları](licenses/) ve [üreticinin kullanım açıklaması](README.upstream.md#licensing-and-usage) geçerlidir.

Türkçe uyarlama ve örnek • Ufuk Efe Kaya. Bu uyarlamanın MathWorks tarafından onaylandığına ilişkin bir iddia yoktur.
