# ✨ Game Feel & Oynanış Cilası Kontrol Listesi

> Bir oyunun "amatör" değil **profesyonel indie oyun** gibi hissettirmesi için her oyun projesinde kontrol edilecek temel liste (`@edindev` ve indie platformer/RPG standartları):

---

## 1. Platformer & Hareket Akıcılığı (Oyuncuyu Affetme)
- [ ] **Coyote Time (~0.10 sn):** Platform kenarından düştükten hemen sonraki 100 ms içinde zıplamaya basılırsa hâlâ zıplayabilsin.
- [ ] **Jump Buffering (~0.10 sn):** Yere değmeden hemen önce zıplamaya basılırsa yere değdiği karede otomatik zıplasın.
- [ ] **Değişken Zıplama Yüksekliği:** Zıplama tuşunu erken bırakınca dikey hız (`vy`) yarıya düşsün.
- [ ] **Adım Atma & Hafif Sekme Animasyonu:** Yürürken kol/bacak karesi değişsin, hafif ritmik sekme + esneme (*squash & stretch*) olsun ve karakter gittiği yöne dönsün.
- [ ] **Duvar Kayması & Duvar Zıplaması:** Havada dikey duvara yaslanınca yavaş kayma + sürtünme tozu + zıplayınca ters yöne fırlama.

## 2. Darbe & Ödül Hissi ("Juice")
- [ ] **Toz & Kıvılcım Parçacıkları:** Zıplama kalkış tozu, yere iniş tozu, koşu ayak tozu, altın kıvılcımı, düşman patlaması.
- [ ] **Micro Hit-Stop (0.04–0.06 sn):** Düşman ezme, kritik vuruş, Mükemmel Savuşturma ve Boss darbesinde anlık kısa donma.
- [ ] **Screen Shake (Ekran Sarsıntısı):** Şiddeti olaya göre ayarlı kısa kamera titremesi (hafif: trambolin, orta: düşman, güçlü: Boss/ölüm).
- [ ] **Hız İzi (Afterimage / Trail):** Yüksek hızda, trambolinde veya duvar zıplamasında karakterin arkasında sönen silüet izi.
- [ ] **Yüzen Yazılar (Floating Text):** `+5`, `+25 HAZİNE!`, `KRİTİK!`, `MÜKEMMEL SAVUŞTURMA!`.
- [ ] **Sandık / Ödül Açılışı:** Dikey ışık hüzmesi + altın parçacık fıskiyesi.

## 3. Düşman & Boss Adaleti
- [ ] **Sakin Volta + Gerçek Bakış Yönü:** Düşmanlar görmedikleri zaman sakin volta atsın; yalnızca baktıkları yönde oyuncuyu görünce `!` uyarısıyla hızlansın.
- [ ] **Boss Saldırı Uyarısı (Telegraph):** Ağır saldırıdan önce `0.6–0.75 sn` yerde yanıp sönen **kırmızı tehlike bölgesi** gösterilsin ki oyuncu adil şekilde kaçabilsin veya savuşturabilsin.
- [ ] **Temalı Engeller:** Her yeni haritada/bölgede engellerin görseli değişsin (ör. 1. harita taş diken → 2. harita lav dikeni → 3. harita neon lazer).
