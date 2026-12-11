# Şehir Dayanıklılık Simülatörü – Infrastructure

Sistemi Docker ile tek komutla ayağa kaldırır; mimari belgeler `docs/` klasöründe.

| Repo | İçerik |
| --- | --- |
| `sehir-simulator-backend` | FastAPI + hesap modülleri (Python) |
| `sehir-simulator-frontend` | React + Leaflet arayüzü |
| `sehir-simulator-infrastructure` | docker-compose, Makefile, belgeler |

```
Tarayıcı ──► frontend (nginx :8080) ──/api──► backend (FastAPI :8000) ──► veri/ (OSM, İBB, TÜİK)
```

## Kurulum (Docker)
```bash
git clone https://github.com/<kullanici>/sehir-simulator-infrastructure.git
cd sehir-simulator-infrastructure
./scripts/klonla.sh <kullanici>   # backend ve frontend'i yan yana klonlar
make veri                         # bir kez: OSM verisi (yol, bina, yaya ağı)
make kritik                       # isteğe bağlı
make baslat                       # http://localhost:8080 · Swagger: http://localhost:8000/docs
```

Docker olmadan: `./scripts/gelistirme.sh` komutları yazdırır.

- Planlama arayüzü: `http://localhost:8080` · Vatandaş sayfası (telefon, QR): `http://localhost:8080/vatandas/`
- Başka ilçe: `make veri ILCE_PROFILI=basaksehir` ve `make baslat ILCE_PROFILI=basaksehir`
- Resmî toplanma alanları: `make toplanma DOSYA=veri/liste.csv` · İBB deprem senaryosu: `veri/deprem_senaryosu.csv`
- `.env`: `YONETICI_ANAHTARI` (bildirim onayı, saha yönetimi, tatbikat), `GOREVLI_ANAHTARI` (saha görevlisi sayfası `/gorevli/`), `ANTHROPIC_API_KEY` (isteğe bağlı yönetici özeti)

## Sık karşılaşılan sorunlar
| Belirti | Çözüm |
| --- | --- |
| Arayüz "Backend bekleniyor…" diyor | Backend açılırken yol ağını yükler, birkaç saniye bekleyin. Sürerse `make durum` / `make log` |
| `ECONNREFUSED ::1:8000` (yerel kurulum) | Güncel frontend 127.0.0.1 kullanır; backend'i `--host 127.0.0.1 --port 8000` ile başlatın |
| "Veri dosyası bulunamadı" | `make veri` (Docker) ya da `python veri_indir.py` |
| Port dolu | `.env` içinde `BACKEND_PORT` / `FRONTEND_PORT` değiştirin |

## Analizler
`make duyarlilik` hastane kapasitesi, afet şiddeti ve saat duyarlılığını; `make rotalar` ve `make dogrulama` gerçek
seyahat süreleriyle karşılaştırmayı çalıştırır. Çıktılar `veri/analiz_sonuclari/` klasöründedir (ayrıntı: backend `analiz/README.md`).

## İnternette yayın (Hugging Face Spaces)
`huggingface/` klasörü tek kapsayıcılık bir Docker Space'tir: kodu GitHub'dan çeker, arayüz ve API aynı adreste çalışır.
Space'e `Dockerfile` ve `README.md` ile backend'in `veri/` klasörü yüklenir.

## Belgeler
`docs/` – UML paket, kullanım durumu, sıra, aktivite, veri akış, dağıtım ve ER diyagramları (PDF + draw.io).
