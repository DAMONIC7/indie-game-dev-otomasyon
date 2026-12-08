# 🎮 Bağımsız Oyun Geliştirme Otomasyon Kiti (Sıfırdan, Adım Adım Rehber)

> **Bu depo ne işe yarar?**
> Tek başına (indie) oyun yaparken **tasarım → kod → efekt → test → ücretsiz yayın** süreçlerinin tamamını yapay zeka ajanları (**Antigravity / Codex / Gemini**) ile otomatikleştirmek için hazırlanmış **sıfırdan, hiçbir şeyi atlamayan, herkesin anlayacağı** tam kurulum ve çalışma rehberidir.
>
> *(Not: Bu rehber tamamen **oyun geliştirme** içindir — video/film kurgusu içermez.)*

---

## 📦 Bu Depoda Neler Var?

| Dosya | Ne İşe Yarar? |
|---|---|
| `README.md` | Şu an okuduğun **sıfırdan kurulum ve kullanım rehberi**. |
| `kurulum.ps1` | Windows'ta **tek komutla** tüm ücretsiz oyun efektlerini (`pixelfx`), tanıtım aracı (`/brag`) ve tasarım becerilerini (skill) doğru klasörlere kuran **otomatik kurulum scripti**. |
| `GEMINI_UI_PROMPTLARI.md` | Oyununun Ana Menü, Bölüm Seçimi, Karakter, Mağaza ve Oyun İçi HUD tasarımlarını Gemini'a çizdirmek için kopyala-yapıştır prompt şablonları. |
| `MASTER_PLAN_SABLONU.md` | Kendi oyununu **Codex**'e günlerce bozmadan, parça parça (Ticket mantığıyla) inşa ettirme şablonu. |
| `GAME_FEEL_KONTROL_LISTESI.md` | Oyununu "amatör prototip"ten "profesyonel indie oyun" hissine çıkaran Game Feel & mekanik kontrol listesi. |

---

## 🪜 ADIM 1 — Bilgisayarın Hazırlanması (İlk Defa Kuruyorsan)

Aşağıdaki 2 temel araç bilgisayarında yoksa önce bunları kur (ikisi de **%100 ücretsiz**):

1. **Node.js (LTS sürümü):**
   - İndir: https://nodejs.org/ (Yeşil **LTS** butonuna bas, ileri-ileri diyerek kur).
   - Kontrol etmek için Windows'ta **Başlat → PowerShell** yazıp aç ve şunu yaz:
     ```powershell
     node -v
     ```
     `v20...` veya `v22...` gibi bir sayı görüyorsan tamamdır!

2. **PowerShell Script İznini Açma (Kırmızı Hata Almamak İçin ŞART!):**
   - Windows güvenlik gereği `.ps1` dosyalarının çalışmasını varsayılan olarak engeller (`running scripts is disabled` hatası).
   - Bunu **bir kez** kalıcı olarak açmak için PowerShell'e şu tek satırı yapıştırıp **Enter**'a bas (onay sorarsa `E` veya `Y` yazıp Enter'a bas):
     ```powershell
     Set-ExecutionPolicy -Scope CurrentUser RemoteSigned
     ```
   - *(Bunu yapmazsan bile komutların sonuna `.cmd` ekleyerek `npm.cmd`, `codex.cmd` şeklinde çalıştırabilirsin.)*

---

## 🪜 ADIM 2 — Tek Komutla Tüm Oyun Araçlarını & Skill'leri Kur (`kurulum.ps1`)

Bu depodaki `kurulum.ps1` scripti şunların **tamamını tek seferde** indirip doğru klasörlere kurar:

1. **`pixelfx` (244 Hazır Pixel-Art Oyun Efekti — MIT Lisanslı):**
   - Ateş, patlama, buz, şimşek, sihir, hava durumu, UI efektleri (21 kategori).
   - **Nereye kurulur?** `D:\Game\Tools\pixelfx-main`
   - **Kurulumsuz canlı galeri (Unity / Godot Sprite Sheet dışa aktarma):** https://patch-gg.github.io/pixelfx
2. **`/brag` (Oyunundan Tek Komutla Tanıtım Videosu):**
   - **Nereye kurulur?**
     - Antigravity: `C:\Users\<KULLANICI>\.gemini\config\skills\brag`
     - Codex: `C:\Users\<KULLANICI>\.codex\skills\brag`
   - **Web sürümü:** https://letsbrag.app
3. **5 Profesyonel Tasarım & 3D/Animasyon Skill Paketi:**
   - **`canvas-design`** (Anthropic): Oyun afişi, kapak görseli, logo/poster tasarımı.
   - **`emil-design-eng`** (Emil Kowalski): Arayüz cilası, buton/menü hissi, mikro etkileşimler.
   - **`gsap-skills`** (GreenSock): Akıcı web/UI animasyonları.
   - **`threejs-skills`**: Blender açmadan 3D sahneler, materyaller ve shader'lar.
   - **`hallmark`**: Klişe yapay zeka tasarımı ("AI slop") yerine özgün, el yapımı web/arayüz tasarımı.
   - **Nereye kurulur?** Hem Antigravity (`~\.gemini\config\skills\`) hem Codex (`~\.codex\skills\`) içine **otomatik** kopyalanır!

### Nasıl Çalıştırılır?
1. Bu depoyu indir (`Code → Download ZIP`) ve masaüstüne veya `D:\Game\GameDevOtomasyon` klasörüne çıkart.
2. **PowerShell**'i aç ve şu iki komutu sırayla yaz:
   ```powershell
   cd D:\Game\GameDevOtomasyon
   .\kurulum.ps1
   ```
3. 15–30 saniye bekle. Ekranda **`TUM KURULUMLAR TAMAMLANDI`** yazısını gördüğünde her şey doğru klasörlere yerleşmiş demektir!

---

## 🪜 ADIM 3 — OpenAI Codex CLI Kurulumu & Plus Kotasını Bitirmeden Kullanma

### 3.1 Kurulum
PowerShell'de şu tek komutu çalıştır:
```powershell
npm.cmd install -g @openai/codex
```

### 3.2 Oyun Klasöründe Codex'i Açma
Örneğin oyunun `D:\Game\BenimOyunum` klasöründeyse:
```powershell
cd D:\Game\BenimOyunum
codex.cmd
```
- İlk açılışta tarayıcı açılır ve **ChatGPT Plus / Pro** hesabınla giriş yaparsın (ekstra ücret yok, mevcut aboneliğini kullanır).

### 3.3 Plus Kotasını 3 Kat Uzun Götüren 3 Altın Kural
1. **Model & Efor Seçimi:** Codex içinde `/model` yaz:
   - Çoğu görev için: **Standart Codex modeli + `medium` efor** seç (`high` kotayı çok hızlı yer).
   - Büyük veri/eşya/rün tabloları için: **`mini` / `Luna`** gibi hafif modeli seç.
2. **Her 2 Ticket'ta Bir `/new` Yaz:** Sohbet uzadıkça her mesajda tüm geçmiş tekrar okunup kotanı tüketir. Planın `MASTER_DEVELOPMENT_PLAN.md` dosyasında yazılı olduğu için `/new` yazıp temiz sohbet açtığında hiçbir bilgi kaybolmaz!
3. **Unity / Godot İçin Altın Uyarı:** Codex'e komut verirken sonuna şunu ekle:
   > *"Mevcut `.meta` ve `.asmdef` dosyalarına dokunma. `Unity.exe` veya `mono.exe` çalıştırma, testleri ben Editör'den çalıştıracağım."*
   *(Bu sayede Windows'ta `mono.exe` bellek hatası almazsın.)*

---

## 🪜 ADIM 4 — Özgün Oyun Üretim İş Akışı (Klon Hissinden Kurtulma)

Bir oyunun "çalıntı/klon" gibi durmaması için şu **4 adımlı otomasyon döngüsünü** izle:

### 1. Özgün Tema + Tek İmza Mekanik Seç
Klişe *Savaşçı–Okçu–Büyücü + Slime–Goblin* yerine ya evreni değiştir (Siber Masaüstü, Anadolu Mitolojisi, Biyo-Simya) ya da oyuncunun gerçekten kontrol ettiği **imza bir mekanik** koy (Zamanlamalı Savuşturma, Hat Pozisyonlama, Sınıflar Arası Kombo, Mantık/Build Duvarları).

### 2. Önce Görseli Gemini'a Tasarlat, Sonra Koda Dök!
Kodlamadan önce [GEMINI_UI_PROMPTLARI.md](GEMINI_UI_PROMPTLARI.md) içindeki promptları yandaki **Gemini**'a yapıştır:
- Ana Menü → Bölüm Seçimi (4×3 Buton Izgarası) → Karakter → Mağaza → Oyun İçi HUD/Duraklatma.
- Çıkan görselleri referans vererek ajanına **"Bu görseli birebir koda dök"** de.

### 3. Büyük Oyunu Atomik Ticket'lara Böl
Tek seferde *"Bana dev bir RPG yap"* dersen yapay zeka dağılır. Bunun yerine [MASTER_PLAN_SABLONU.md](MASTER_PLAN_SABLONU.md) dosyasını oyununun kök klasörüne koy ve Codex'e her oturumda sadece **1–2 Ticket** ver:
```text
MASTER_DEVELOPMENT_PLAN.md dosyasını oku. Sadece T1.1 ve T1.2 görevlerini uygula.
Mevcut .meta dosyalarına dokunma, test ekle ve özet ver. T1.3'e geçme.
```

### 4. Game Feel Cilası Ekle (Oyunu Tok Hissettiren Sır)
Oyun çalışınca [GAME_FEEL_KONTROL_LISTESI.md](GAME_FEEL_KONTROL_LISTESI.md) dosyasındaki maddeleri (Coyote Time, Jump Buffer, Toz Parçacıkları, Hit-Stop, Screen Shake, Boss Kırmızı Saldırı Uyarısı, Hız İzi) tek tek ekle.

---

## 🪜 ADIM 5 — Oyununu ve Portföyünü %100 Ücretsiz Yayınla (0 TL)

Kredi kartı ve alan adı parası olmadan iki ücretsiz vitrin aç:

1. **Kişisel Portföy Siten (GitHub Pages — `kullaniciadin.github.io`):**
   - GitHub'da sağ üst **`+` → New Repository** de.
   - Depo adını **birebir** `KULLANICIADIN.github.io` yap ve **Public** seç.
   - `index.html`, `style.css`, `script.js` dosyalarını **Add file → Upload files** ile yükleyip `Commit changes` de.
   - `Settings → Pages` sekmesinde `main / (root)` seçili olsun → 1–2 dakika içinde `https://KULLANICIADIN.github.io/` adresin HTTPS'li şekilde yayına girer!
2. **Oyun İndirme & WebGL Sayfan (`itch.io`):**
   - https://itch.io üzerinden ücretsiz geliştirici hesabı açıp oyunlarının Windows/Android/WebGL sürümlerini paylaş.

---

## ❓ Sık Karşılaşılan Hatalar ve 10 Saniyelik Çözümleri

| Hata | Çözüm |
|---|---|
| `running scripts is disabled on this system` | PowerShell'de `Set-ExecutionPolicy -Scope CurrentUser RemoteSigned` çalıştır veya `codex.cmd` / `npm.cmd` kullan. |
| `mono.exe - Application Error` (Unity + Codex) | `Tamam` deyip kapat, kodun bozulmadı. Codex'e *"Unity.exe / mono.exe çalıştırma"* de. |
| Codex çok hızlı kota bitiriyor | `/model` ile `medium` (veya tablolarda `mini`) seç ve her 2 ticket'ta `/new` yaz. |
| Unity'de yeni `.cs` dosyaları görünmüyor | Unity Editor penceresine bir kez tıkla; `.meta` dosyalarını otomatik oluşturup derler. |
