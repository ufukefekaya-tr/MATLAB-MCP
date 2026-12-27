# MATLAB MCP Server kurulumu

[Başlangıç](README.md) · [Doğrulama](KANIT.md) · [Üreticinin kılavuzu](README.upstream.md#manual-setup)

## 1. MATLAB kurulumunu kontrol edin

Öğrenciyseniz ilk olarak [üniversiteniz üzerinden ücretsiz erişimi kontrol edin](OGRENCI_LISANSI.md). Tarayıcıdaki MATLAB Online Basic bu yerel kurulum adımını karşılamaz.

Üretici, yerel MATLAB R2021a veya daha yeni bir sürüm ve geçerli bir lisans istiyor. MATLAB’ı açın, komut penceresinde `version` ve `matlabroot` çalıştırın. Terminalde Windows için `where.exe matlab`, Linux veya macOS için `command -v matlab` ile kurulumun PATH üzerinden bulunabildiğini kontrol edin.

MathWorks, Claude Code, GitHub Copilot CLI ve Codex için [Agentic Toolkit Installer](https://github.com/matlab/agentic-toolkit-installer) öneriyor. Aşağıdaki elle kurulum, sürümü v0.18.0’da sabitlemek içindir. Aynı sunucuyu iki kez eklemeyin.

## 2. İşletim sisteminize uygun dosyayı indirin

[Resmî v0.18.0 sürüm sayfasından](https://github.com/matlab/matlab-mcp-server/releases/tag/v0.18.0) doğru dosyayı seçin. Bu depoda çalıştırılabilir sunucu dosyası dağıtılmıyor.

| Sistem | Dosya |
| --- | --- |
| Windows x64 | `matlab-mcp-server-windows-x64.exe` |
| Linux x64 | `matlab-mcp-server-linux-x64` |
| macOS, Apple işlemci | `matlab-mcp-server-macos-arm64` |
| macOS, Intel işlemci | `matlab-mcp-server-macos-x64` |

Windows’ta sunucu dosyasını `C:\MCP` içine yerleştirin. PowerShell ile özetini alın ve [kaydedilen SHA-256 değeriyle](KANIT.md#dosya-özetleri) karşılaştırın.

```powershell
Get-FileHash 'C:\MCP\matlab-mcp-server-windows-x64.exe' -Algorithm SHA256
```

Eşleşiyorsa sürümü kontrol edin ve boş bir deneme klasörü oluşturun.

```powershell
& 'C:\MCP\matlab-mcp-server-windows-x64.exe' --version
New-Item -ItemType Directory -Path 'C:\MCP\deneme'
```

Linux’ta `sha256sum DOSYA`, macOS’ta `shasum -a 256 DOSYA` kullanın. Doğru özeti gördükten sonra `chmod u+x DOSYA` ile çalıştırma izni verin. Linux için örnek komutlar aşağıda. Dosyanın indirildiği dizinde çalıştırın.

```sh
chmod u+x ./matlab-mcp-server-linux-x64
./matlab-mcp-server-linux-x64 --version
mkdir -p "$HOME/matlab-deneme"
```

## 3. İstemciyi bağlayın

### VS Code ve GitHub Copilot

Yalnız deneme klasörünü çalışma alanı olarak açın. `.vscode/mcp.json` dosyasına şu yapılandırmayı ekleyin. Dosya zaten varsa mevcut sunucuları koruyarak yalnızca `servers` içindeki `matlab` kaydını birleştirin.

```json
{
  "servers": {
    "matlab": {
      "type": "stdio",
      "command": "C:\\MCP\\matlab-mcp-server-windows-x64.exe",
      "args": [
        "--initial-working-folder=C:\\MCP\\deneme",
        "--matlab-session-mode=new",
        "--disable-telemetry=true"
      ]
    }
  }
}
```

Linux ve macOS’ta iki yolu da tam dosya ve klasör yollarınızla değiştirin. Sunucuyu istemciden başlatın. `new` ayrı bir MATLAB oturumu ister. Telemetri sunucuda varsayılan olarak açıktır ve bu örnekte kapatılır. Başlangıç klasörü dosya erişimini kısıtlamaz. Çalıştırılacak her komutu ve dosya yolunu inceleyin.

### Codex CLI

Linux için, indirdiğiniz sunucu dosyasının bulunduğu dizinde şu komutu çalıştırın.

```sh
codex mcp add matlab -- "$PWD/matlab-mcp-server-linux-x64" --initial-working-folder="$HOME/matlab-deneme" --matlab-session-mode=new --disable-telemetry=true
```

Windows için aynı komutta tam Windows yollarını kullanın. Üreticinin [Codex notlarına](README.upstream.md#codex) göre Windows’ta `config.toml` içindeki `[mcp_servers.matlab]` bölümüne `env_vars = ["WINDIR"]` eklenmelidir. Linux’ta grafik pencereleri için aynı bölümde `env_vars = ["DISPLAY"]` gerekebilir. Mevcut değişken listelerini koruyun.

## 4. İlk bağlantıyı sınayın

1. İstemcide [beş aracın](kanit/mcp-stdio.json) listelendiğini kontrol edin. Bu aşama yalnızca MCP bağlantısını doğrular.
2. `detect_matlab_toolboxes` çağrısına onay verin. MATLAB sürümünü doğrulayın. İlk araç çağrısı MATLAB’ı açabileceğinden bekleme süresi uzayabilir.
3. [PID dosyasını](ornekler/pid_karsilastir.m) deneme klasörüne alın. Aynı isimde bir `.p` dosyası varsa onu çalıştırma riski nedeniyle temiz bir klasör kullanın. [Örnek istekteki](README.md#kendi-bilgisayarınızda-deneyin) sırayla statik denetim ve çalıştırma yapın.

## Sorun giderme

- **MATLAB bulunamıyor.** `args` listesine `--matlab-root=` ile başlayan ve `matlabroot` sonucunu içeren tek bir dize ekleyin. Yolun sonuna `bin` eklemeyin. JSON’da ters eğik çizgileri çift yazın.
- **Linux’ta “socket path is too long” hatası var.** İstemcinin sunucuya aktardığı `TMPDIR` için kullanıcıya özel kısa bir geçici dizin seçin. Testte uzun geçici yol kısaltılınca bağlantı kuruldu.
- **Araçlar var, betik çalışmıyor.** MATLAB lisansını, sürümü ve `script_path` alanındaki mutlak yolu kontrol edin. Hata sürerse [üreticinin destek kanallarına](README.upstream.md#contact-support) başvurun. Günlükleri paylaşmadan önce kişisel ve proje bilgilerini çıkarın.
