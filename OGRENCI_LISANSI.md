# Öğrenciler MATLAB’a nasıl ücretsiz erişebilir?

[Başlangıç](README.md) · [MCP kurulumu](KURULUM.md) · [PID örneği](ornekler/pid_karsilastir.m)

**Önce üniversitenizin kampüs lisansını kontrol edin.** Okulunuzun MathWorks ile yaptığı Campus-Wide anlaşması sizi kapsıyorsa MATLAB’ı kişisel bilgisayarınıza ayrıca ücret ödemeden kurabilirsiniz. Öğrenci e-posta adresi tek başına lisans sağlamaz.

| Erişiminiz | Neler yapabilirsiniz? | Bu depodaki yerel MCP |
|---|---|---|
| Üniversitenin masaüstü kurulumunu kapsayan kampüs lisansı | Kurumun izin verdiği eğitim ve araştırma çalışmalarında MATLAB kullanabilirsiniz. | Evet, yerel kurulumla |
| Ücretsiz MATLAB Online Basic | Tarayıcıda ayda 20 saate kadar kod çalıştırabilirsiniz. | Masaüstü kurulumu sağlamaz |
| Uygun kullanıcılar için 30 günlük deneme | Deneme koşulları kapsamında masaüstü sürümünü kurabilirsiniz. | Yerel kurulumla, deneme süresince |
| Ücretli MATLAB and Simulink Student Suite | Öğrenci lisansının kapsamındaki ürünleri kurabilirsiniz. | Evet, yerel kurulumla |

## 1. Üniversiteniz üzerinden erişimi açın

1. Üniversitenizin bilgi işlem sayfasında **MATLAB kampüs lisansı** arayın. Kurumunuzun yönlendirdiği MathWorks portalını açın. Örnek olarak [ODTÜ’nün kurulum sayfasını](https://faq.cc.metu.edu.tr/tr/matlab) inceleyebilirsiniz. Kendi okulunuzun bağlantısını kullanın.
2. Portalda **Get MATLAB and Simulink** bölümünden **Sign in to get started** seçeneğine basın. Portalı bulamazsanız [MathWorks öğrenci sayfasındaki Get MATLAB](https://www.mathworks.com/products/matlab/student.html) seçeneğini deneyin.
3. Üniversitenizin verdiği e-posta adresiyle MathWorks hesabınıza giriş yapın veya yeni hesap oluşturun. İstenirse okulunuzun giriş ekranında doğrulama yapın.
4. **Install MATLAB** seçeneğiyle işletim sisteminize uygun kurucuyu indirin. Lisans sorulduğunda kurumunuza bağlı **MATLAB (Individual)** seçeneğini seçin.
5. MATLAB’ı bilgisayarınızda açın ve aynı hesapla giriş yapın. Komut penceresinde aşağıdaki iki komutu ayrı ayrı çalıştırın.

```matlab
version
matlabroot
```

Sürüm **R2021a veya daha yeni** olmalı. `matlabroot` bilgisayarınızdaki kurulum dizinini göstermeli. Artık [MCP kurulumuna](KURULUM.md) geçebilirsiniz. Bu depodaki PID örneği için temel MATLAB yeterlidir. Control System Toolbox ve Simulink gerekmez.

**Install MATLAB görünmüyorsa** önce kurum hesabıyla oturum açtığınızı kontrol edin. Üniversitenizin bilgi işlem biriminden aktif kampüs lisansının öğrenci hesabınızı ve kişisel bilgisayara kurulumu kapsayıp kapsamadığını öğrenin. Erişimi doğrulamadan satın alma yapmanız gerekmez.

## 2. Kampüs lisansınız yoksa

- [MATLAB Online Basic](https://www.mathworks.com/products/matlab-online/matlab-online-versions.html) ile her takvim ayında 20 saate kadar ücretsiz çalışabilirsiniz. [MATLAB Online](https://matlab.mathworks.com/) içinde yeni bir betik açıp [PID kodunu](ornekler/pid_karsilastir.m) yapıştırın. Dosyayı `pid_karsilastir.m` adıyla kaydedip **Run** düğmesine basın. Eğriler için [README’deki çizim komutlarını](README.md#kendi-bilgisayarınızda-deneyin) kullanın. Bu yol betiği tarayıcıda denemek içindir. Yerel MCP bağlantısı kurmaz.
- Masaüstü sürümünü denemek için [MathWorks’ün 30 günlük deneme seçeneğini](https://www.mathworks.com/campaigns/products/trials.html) inceleyin. Uygunluk ve kullanım koşullarını başvuru sırasında kontrol edin.
- Uzun süreli bireysel erişim gerekiyorsa [ücretli öğrenci paketini](https://www.mathworks.com/products/matlab/student.html) değerlendirin. Fiyatı ülkenize göre MathWorks mağazasında doğrulayın.

## Lisans ve kullanım kapsamı

GitHub’dan bu depoyu indirmek MATLAB lisansı vermez. Her kullanıcı kendi yetkisiyle bağlanmalıdır. Aynı MCP sunucusunu birden fazla kullanıcıya açmayın. Ders veya kişisel çalışma için sağlanan hakların ücretli müşteri işlerini de kapsadığını varsaymayın. Ticari kullanım için kurumunuzdan veya MathWorks’ten uygun lisans türünü doğrulayın. Yapay zekâ istemcinizin ücretleri ve veri işleme koşulları ayrıca geçerlidir.

[Resmî kampüs kurulum kılavuzu](https://www.mathworks.com/academia/campus/resources/user-guide.html) · [MathWorks MCP kullanım koşulları](README.upstream.md#licensing-and-usage) · [Üreticinin lisans metni](LICENSE.md)

Erişim seçenekleri 27 Aralık 2026 tarihinde kontrol edildi.
