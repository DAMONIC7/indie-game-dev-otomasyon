# 🎨 Gemini ile Oyun Arayüzü (UI) Tasarlama Prompt Şablonları

> **Nasıl Kullanılır?**
> 1. `https://gemini.google.com/app` adresini aç.
> 2. Aşağıdaki `[OYUN ADI]` ve `[KARAKTER]` kısımlarını kendi oyununa göre değiştirip **aynı sohbet içinde** sırayla gönder (aynı sohbet içinde gönderirsen stil ve karakter 100% tutarlı kalır!).
> 3. Çıkan görselleri kodlama ajanına (Antigravity / Codex) verip *"Bu görseli birebir koda dök"* de.

---

## 1. Ana Menü (Giriş Ekranı)
```text
16:9 yatay (landscape) mobil/PC 2D pixel-art oyunu için profesyonel bir giriş ekranı (Ana Menü) UI tasarım görseli oluştur.
Oyun adı: '[OYUN ADI]' (üst ortada parlak altın sarısı kalın pixel-art logo ve küçük bir ikon).
Karakter: Merkezde yosunlu taş bir kaide üzerinde hafifçe zıplayan sevimli, parlak renkli pixel-art kahraman ([KARAKTER TARİFİ]).
Arka plan: Canlı 16-bit modern pixel-art; katmanlı sisli dağlar, çam ağaçları, uçan küçük adacıklar, parlayan ateşböcekleri ve derin lacivertten gün batımına geçişli gökyüzü.
Arayüz (UI):
- Sol üstte seviye ve XP çubuğu ('LV.1'), sağ üstte altın sikke sayacı ('250').
- Orta altta parlak altın-turuncu büyük 'MACERAYA BAŞLA' butonu ve altında küçük 'ÇIKIŞ YAP' butonu.
- En altta 3 adet net pixel-art sekme: 'KARAKTER', 'ANA MENÜ' (seçili/altın çerçeveli), 'MAĞAZA'.
Temiz, yüksek kontrastlı, hiçbir eleman üst üste binmesin, filigran olmasın.
```

## 2. Bölüm Seçimi (4x3 Buton Izgarası)
```text
Aynı '[OYUN ADI]' oyununun 16-bit modern pixel-art görsel stiline birebir uyumlu, 16:9 yatay bir 'BÖLÜM SEÇİMİ' ekranı UI tasarım görseli oluştur.
Harita yolu yerine temiz ve düzenli BUTON IZGARASI (4 sütun x 3 satır = 12 adet kalın 3D eğimli pixel-art bölüm butonu) olsun:
- Sol üstte '< MENÜ', üst ortada altın çerçeveli 'BÖLÜM SEÇİMİ' başlığı.
- 1. Bölüm (Seçili): Parlak altın-turuncu buton + üstünde kahraman.
- 2-3. Bölümler (Açık): Canlı yeşil/turkuaz butonlar + altında 3 yıldız.
- 4-11. Bölümler (Kilitli): Koyu lacivert-gri butonlar + köşede kilit ikonu.
- 12. Bölüm (Boss): Mor-altın özel buton + üstünde taç ikonu.
- Altta solda seçili bölüm bilgi bandı, sağda parlak altın 'OYNA ▶' butonu. Filigran olmasın.
```

## 3. Karakter Özelleştirme Ekranı
```text
Aynı '[OYUN ADI]' görsel stiline birebir uyumlu 16:9 'KARAKTER' ekranı UI tasarım görseli oluştur:
- Üstte sol 'LV.1' + XP barı, ortada altın çerçeveli 'KARAKTER' başlığı, sağda altın sayacı.
- Ortada mistik parıltılı yosunlu kaide üzerinde büyük kahraman önizlemesi.
- Altında 2 adet '<' ve '>' butonlu seçim satırı: 'KIYAFET: ...' ve 'YÜZ: ...'.
- En altta 3 sekme: 'KARAKTER' (seçili), 'ANA MENÜ', 'MAĞAZA'. Filigran olmasın.
```

## 4. Mağaza Ekranı (3x2 Ürün Kartları)
```text
Aynı '[OYUN ADI]' görsel stiline birebir uyumlu 16:9 'MAĞAZA' ekranı UI tasarım görseli oluştur:
- Üst ortada altın çerçeveli 'MAĞAZA' başlığı, hemen altında 'KIYAFETLER' (aktif) ve 'YÜZLER' sekmeleri.
- Orta alanda 3 sütun x 2 satır = 6 adet koyu lacivert kalın 3D pixel-art ürün kartı.
- Her kartta solda dairesel kaide içinde farklı kostüm önizlemesi, sağda isim ve durum rozeti ('✓ KUŞANILDI', 'KUŞAN', '50 ALTIN', '🔒 LV.3').
- En altta 'KARAKTER', 'ANA MENÜ', 'MAĞAZA' (seçili). Filigran olmasın.
```

## 5. Oyun İçi HUD & Duraklatma Penceresi
```text
Aynı '[OYUN ADI]' görsel stiline birebir uyumlu 16:9 'OYUN İÇİ HUD & DURAKLATILDI PENCERESİ' UI tasarım görseli oluştur:
- Arka planda canlı 16-bit oyun sahnesi (hafif karartılmış).
- Sağ üstte altın çerçeveli dişli (Ayarlar) butonu, sol altta yarı saydam '◄' ve '►' yön butonları, sağ altta turkuaz-altın 'ZIPLA' ve 'TUT' butonları.
- Merkezde altın çerçeveli koyu lacivert 'DURAKLATILDI' penceresi: parlak altın 'DEVAM ET', 8 bölmeli 'EFEKT SESİ' ve 'MÜZİK SESİ' çubukları, altta yan yana 'YENİDEN BAŞLAT' ve 'ANA MENÜYE ÇIK'. Filigran olmasın.
```
