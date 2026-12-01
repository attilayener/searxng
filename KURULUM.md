# SearXNG - Yerel Kurulum (Windows)

## Çalıştırma

`run.bat` dosyasına çift tıklayın. Ardından tarayıcıdan şu adresi açın:

```
http://127.0.0.1:8888
```

Sunucuyu kapatmak için konsol penceresinde `Ctrl+C` tuşlarına basın.

## Kurulum detayları

- Kaynak kod: `https://github.com/searxng/searxng` (repo içine klonlandı)
- Python sanal ortamı: `.venv` (Python 3.14)
- Bağımlılıklar: `requirements.txt` üzerinden kuruldu
- Yapılandırma: `config/settings.yml` ve `config/limiter.toml`
- Gizli anahtar: `run.bat` içinde `SEARXNG_SECRET` olarak tanımlı

## Windows uyumluluk yamaları

SearXNG resmi olarak Unix/Linux için geliştirilir. Yerel çalıştırma için iki küçük yama uygulandı:

1. `searx/valkeydb.py` — Unix'e özgü `pwd` modülü için yedek kontrol eklendi.
2. `searx/webutils.py` — Şablon ve CSS/static dosya yollarında Windows ters eğik çizgi (`\`) sorunu düzeltildi (sayfanın düzgün görünmesi için gerekli).

Ayrıca adlarında `:` bulunan 4 Linux sunucu şablonu (Apache/nginx/uWSGI) Windows'da oluşturulamadı. Bunlar yerel kullanım için gerekli değildir.

## Bağımlılıkları yeniden kurmak

```powershell
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
```
