# Tale of Immortal Fix

*Tale of Immortal* Steam'den `鬼谷八荒` adlı klasöre kurulur. Oyunla gelen MelonLoader, klasör yolunda İngilizce alfabe dışında harf olunca çalışmaz ve oyun açılmaz. Bu araç klasörün adını `TaleOfImmortal` yapar ve Steam'in kaydını buna göre günceller.

[English](#english)

## Nasıl kullanılır

1. ZIP dosyasını bir klasöre çıkarın. Oyunun kendi klasörüne koymayın.
2. `Baslat.bat` dosyasına çift tıklayın.
3. Oyun otomatik bulunmazsa **Gözat** ile `guigubahuang.exe` dosyasını seçin.
4. Steam açıksa kapatın ya da **Steam'i kapat** düğmesine basın.
5. **Düzelt**'e basın, ardından Steam'i açıp oyunu başlatın.

## `Baslat.bat` ne işe yarıyor?

Asıl işi yapan dosya `TaleOfImmortalFix.ps1`, yani bir PowerShell script'i. `Baslat.bat` yalnızca onu açar.

Buna iki nedenle ihtiyaç var:

- `.ps1` dosyasına çift tıklayınca script çalışmaz, genelde Not Defteri'nde açılır.
- Windows varsayılan olarak PowerShell script'lerinin çalışmasını engeller.

`Baslat.bat` script'i şu satırla başlatır:

```bat
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -File "%~dp0TaleOfImmortalFix.ps1"
```

| Parça | Anlamı |
|---|---|
| `-NoProfile` | Kişisel PowerShell ayarlarınızı yüklemez |
| `-ExecutionPolicy Bypass` | Script engelini yalnızca bu çalıştırma için kaldırır, bilgisayarınızın ayarını değiştirmez |
| `-File "%~dp0TaleOfImmortalFix.ps1"` | `.bat` ile aynı klasördeki script'i açar |

Açılışta kısa süre siyah bir konsol penceresi görürsünüz. Script, ana pencereyi konsolsuz ayrı bir PowerShell işleminde açar. Ana pencere gelince siyah pencere kapanır. Program zaten açıksa ikinci kez açılmaz, açık olan pencere öne gelir.

Dosyalar internetten indiği ve imzalı olmadığı için Windows uyarı gösterebilir. Çalıştırmadan önce iki dosyayı da Not Defteri ile açıp okuyabilirsiniz.

## `TaleOfImmortalFix.ps1` ne yapıyor?

### Oyunu bulur

Disk taraması yapmaz, şu kayıtlara bakar:

1. Kayıt defterinden Steam'in yerini okur (`HKCU\Software\Valve\Steam`, orada yoksa `HKLM`).
2. Steam'in `libraryfolders.vdf` dosyasından kütüphane listesini alır.
3. Her kütüphanede `appmanifest_1468810.acf` dosyasını arar ve klasör adını oradan okur.

### Kontrol eder

- Oyunun gerçekten bir Steam kütüphanesinde ve tam yüklü olduğuna bakar.
- Steam veya oyun açıkken **Düzelt** düğmesini kapalı tutar.
- Steam kütüphanesinin yolunda da İngilizce dışı harf varsa işlem yapmaz, çünkü oyun klasörünün adını değiştirmek yetmez.

### Steam'i kapatır (yalnızca siz isterseniz)

**Steam'i kapat** düğmesi `steam.exe -shutdown` komutunu çalıştırır. Steam 60 saniye içinde kapanmazsa sizden kapatmanızı ister. Steam'i hiçbir durumda zorla kapatmaz.

### Düzeltir

1. `appmanifest_1468810.acf` dosyasının bir kopyasını script'in yanındaki `Backups` klasörüne koyar.
2. `鬼谷八荒` klasörünün adını `TaleOfImmortal` yapar.
3. `.acf` dosyasında yalnızca `installdir` değerini `TaleOfImmortal` yapar.
4. Sonucu kontrol eder. Bir adım başarısız olursa yaptıklarını geri alır.

**Eski haline döndür** düğmesi aynı işlemi tersine yapar.

### Yapmadıkları

- Dosya silmez.
- İnternete bağlanmaz.
- Yönetici izni istemez.
- Oyunun içindeki dosyaları ve kayıtlarınızı değiştirmez.

## Bilmeniz gerekenler

- Windows 10 ve 11'de hazır gelen Windows PowerShell 5.1 ile çalışır, ek kurulum gerekmez.
- Oyunu kaldırıp yeniden yüklerseniz aracı tekrar çalıştırmanız gerekebilir.
- Klasörün adı değiştirilemiyorsa oyun klasörünü gösteren Dosya Gezgini pencerelerini kapatın.

## English

Steam installs *Tale of Immortal* into a folder named `鬼谷八荒`. The MelonLoader version shipped with the game does not support non-ASCII paths, so the game never opens. This tool renames the folder to `TaleOfImmortal` and updates `installdir` in Steam's `appmanifest_1468810.acf`.

1. Extract the ZIP file to a folder outside the game folder.
2. Double-click `Baslat.bat`. It only starts `TaleOfImmortalFix.ps1`, because PowerShell scripts do not run on double-click and Windows blocks them by default. The bypass applies to that single run.
3. If the game is not detected, use **Browse** to select `guigubahuang.exe`.
4. Close Steam, or press **Close Steam**. The tool never force-closes it.
5. Press **Fix**, then open Steam and play.

The tool backs up the Steam record first, undoes its changes if a step fails, deletes nothing and does not use the internet. **Restore original** reverses the change.

## Lisans / License

[MIT](LICENSE)
