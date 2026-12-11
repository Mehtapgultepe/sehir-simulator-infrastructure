---
title: Şehir Dayanıklılık Simülatörü
emoji: 🏙️
colorFrom: blue
colorTo: gray
sdk: docker
app_port: 7860
pinned: false
short_description: Yollar kapanınca hastaneye ve toplanma alanına erişim
---

# Şehir Dayanıklılık Simülatörü

Yollar kapandığında hangi mahallelerin hastaneden ve toplanma alanından koptuğunu hesaplayan
karar destek aracı (pilot: Kadıköy). İstanbul Arel Üniversitesi, Bilgisayar Mühendisliği Özel Proje.

Kod: [backend](https://github.com/Mehtapgultepe/sehir-simulator-backend) ·
[frontend](https://github.com/Mehtapgultepe/sehir-simulator-frontend) ·
[altyapı](https://github.com/Mehtapgultepe/sehir-simulator-infrastructure)

Veri: OpenStreetMap (ODbL), Kadıköy Belediyesi Açık Veri (CC BY 4.0), İBB Açık Veri.
Space ayarlarına gizli değişken olarak eklenebilir: `TOMTOM_API_KEY` (canlı trafik), `YONETICI_ANAHTARI`
(bildirim onayı), `ANTHROPIC_API_KEY` (yönetici özeti), `KVKK_ILETISIM` (aydınlatma metni e-postası), `VAPID_ILETISIM` (anlık uyarı iletişimi), `ILCE_PROFILI` (ör. `basaksehir`; `veri/basaksehir/` yüklenmeli).
Vatandaş sayfası: `/vatandas/`. Space yeniden başlarsa bildirimler, anket yanıtları ve pilot ölçümleri silinir (kalıcı disk yok): pilot için kalıcı bir sunucu kullanın.
