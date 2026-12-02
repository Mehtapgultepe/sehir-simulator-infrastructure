# Kısayollar:  make veri  ·  make baslat  ·  make durum  ·  make durdur
COMPOSE = docker compose

veri:          ## OSM verisini indirir (bir kez)
	$(COMPOSE) run --rm backend python veri_indir.py
	$(COMPOSE) run --rm backend python veri_indir.py --bina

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

.PHONY: veri kritik trafik baslat durdur log durum duyarlilik rotalar dogrulama test
