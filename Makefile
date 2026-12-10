# Kısayollar:  make veri  ·  make baslat  ·  make durum  ·  make durdur
# Başka ilçe:   make veri ILCE_PROFILI=basaksehir  ve  make baslat ILCE_PROFILI=basaksehir
COMPOSE = docker compose
export ILCE_PROFILI

veri:          ## OSM verisini indirir (bir kez)
	$(COMPOSE) run --rm backend python veri_indir.py
	$(COMPOSE) run --rm backend python veri_indir.py --bina
	$(COMPOSE) run --rm backend python veri_indir.py --yaya

yaya:          ## Yalnız yaya yol ağını (merdivenler dahil) indirir
	$(COMPOSE) run --rm backend python veri_indir.py --yaya

toplanma:      ## Resmî toplanma alanı listesini ekler: make toplanma DOSYA=veri/afad_toplanma.csv
	$(COMPOSE) run --rm backend python toplanma_alan_yukle.py $(DOSYA) --ekle

kritik:        ## Kritik yol analizini hesaplar (birkaç dakika)
	$(COMPOSE) run --rm backend python kritik.py

trafik:        ## İBB saatlik trafik dosyasını hazırlar: make trafik DOSYA=veri/traffic_density_202410.csv
	$(COMPOSE) run --rm backend python trafik_hazirla.py $(DOSYA)

baslat:        ## Sistemi derleyip başlatır
	$(COMPOSE) up -d --build

durdur:
	$(COMPOSE) down

log:
	$(COMPOSE) logs -f --tail=100

durum:         ## Backend ayakta mı, veri yüklendi mi?
	@curl -s http://localhost:$${BACKEND_PORT:-8000}/api/saglik || echo "Backend yanıt vermiyor: make log"

duyarlilik:    ## Duyarlılık analizi (analiz/sonuclar/ klasörüne CSV + grafik)
	$(COMPOSE) run --rm backend python analiz/duyarlilik.py

rotalar:       ## Doğrulama için rota listesi: veri/dogrulama_rotalar.csv
	$(COMPOSE) run --rm backend python analiz/dogrulama.py oner

dogrulama:     ## Doldurulan gerçek sürelerle karşılaştırma (veri/dogrulama_rotalar.csv)
	$(COMPOSE) run --rm backend python analiz/dogrulama.py degerlendir $(DOSYA)

test:          ## Backend testleri
	$(COMPOSE) run --rm backend python tests/calistir.py

.PHONY: veri yaya toplanma kritik trafik baslat durdur log durum duyarlilik rotalar dogrulama test
