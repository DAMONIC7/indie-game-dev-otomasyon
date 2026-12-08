# 📋 Codex ile Büyük Oyun İnşa Etme — Master Plan & Oturum Şablonu

> **Neden Bu Şablon?**
> Yapay zekaya tek seferde *"Bana dev bir oyun yap"* dersen kodlar birbirine girer ve kotan biter.
> Oyunu **Kilometre Taşlarına (M1–M10)** ve **Küçük Ticket'lara (T1.1, T1.2...)** bölüp proje kök klasörüne `MASTER_DEVELOPMENT_PLAN.md` olarak kaydettiğinde, Codex günlerce sıfır hata ile inşa eder!

---

## 1. Kendi Oyunun İçin `MASTER_DEVELOPMENT_PLAN.md` İskeleti

```markdown
# [OYUNUNUN ADI] — Ana Geliştirme Planı

- **Motor:** Godot 4.x (GDScript 2.0) / Unity 6.3 (C#) / Android (Kotlin)
- **Tür & İmza Mekanik:** [Örn: Aktif savuşturmalı, rün devreli taktiksel RPG]
- **Mühendislik Kuralları:**
  1. Savaş/ekonomi/stat mantığı saf kodda deterministik olmalı (UI'dan ayrı).
  2. Mevcut .meta / proje yapılandırma dosyalarına dokunma.
  3. Her Ticket bitiminde birim testi ekle ve derlemeyi doğrula.

## M1 — Çekirdek Hareket & Savaş Kontrolü
- **T1.1:** Temel hareket / pozisyonlama + girdi sistemi
- **T1.2:** Aktif savuşturma / zıplama / özel yetenek mekaniği

## M2 — Stat, Gelişim & Matematik Motoru
- **T2.1:** Temel nitelikler (STR/AGI/INT/VIT/PEN/WIS) + manuel puan dağıtımı + Respec
- **T2.2:** Türetilmiş savaş statları + Zırh/Delme/Direnç formül motoru

## M3 — Rün / Yetenek / Eşya Derinliği
- **T3.1:** Rün aileleri & kademe birleştirme
- **T3.2:** Komşu bağlantı sinerjileri & Kilittaşı kuralları
- **T3.3:** Ekipman Affix (Ön/Son Ek) ve Set Bonusları

## M4 — Diyarlar, Düşman AI & Çok Fazlı Bosslar
- **T4.1:** Her biri farklı mantık/build duvarı olan özgün diyarlar
- **T4.2:** Düşman arketipleri (volta atan, görünce hızlanan, şifacı, kalkanlı) + zayıflık etiketleri
- **T4.3:** Çok fazlı Boss AI + kırmızı saldırı uyarı alanları (Telegraph)

## M5 — Taktiksel UI, Game Feel, Save & Denge Testleri
- **T5.1:** HUD, stat dökümü tooltip'leri, mağaza/demirci arayüzü
- **T5.2:** Parçacıklar, hit-stop, screen shake, ses efektleri
- **T5.3:** Versiyonlu kayıt sistemi (Save Migration) + tam otomatik denge testleri
```

---

## 2. Codex'e Her Oturumda Vereceğin Kopyala-Yapıştır Komut

Her oturuma başlamadan önce Codex'te **`/new`** yaz, sonra şunu yapıştır:

```text
MASTER_DEVELOPMENT_PLAN.md dosyasını oku.
Sadece T1.1 ve T1.2 görevlerini plandaki tüm kurallara uyarak uygula.
Mevcut .meta ve proje ayar dosyalarına dokunma.
İlgili birim testlerini ekle; Unity.exe veya mono.exe çalıştırma (testleri ben Editör'den çalıştıracağım), derleme/kod kontrolü yapıp değişen dosyaların özetini ver. T1.3'e geçme.
```

Bitince tekrar **`/new`** yazıp `T1.3 ve T1.4` şeklinde sonuna kadar ilerle!
