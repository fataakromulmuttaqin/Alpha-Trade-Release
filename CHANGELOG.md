# Changelog — Alpha Trade

## Changelog V1.3.7

- Notifikasi slippage per entry/exit dihapus.
- Slippage diakumulasi per pair dan dimasukkan ke report periodik (default tiap 1 jam).
- Report menampilkan jumlah entry/exit, total poin MT5, dan estimasi biaya/hemat per pair.
- Tidak ada perubahan strategi, risk, UI, preset, lisensi, atau format Telegram lain.
- Versi **1.3.7**.

## Changelog V1.3.6

- Notifikasi Telegram slippage untuk Scalping (entry/exit) dan Intraday (entry + exit monitor): selisih harga, poin MT5, dan estimasi biaya/hemat.
- Notifikasi entry Intraday menampilkan harga fill vs request.
- Alert dikirim hanya jika slippage material, agar tidak spam.
- Tidak ada perubahan strategi, risk, UI, preset, lisensi, atau format Telegram lain.
- Versi **1.3.6**.

## Changelog V1.3.5

- Guard sinyal candle basi di Scalping dan Intraday: sinyal dari candle closed yang terlalu tua tidak dieksekusi setelah weekend, gap data, atau restart.
- Penanda sinyal Intraday disimpan ke `data/intraday_seen.json`; restart dalam candle yang sama tidak memicu entry duplikat.
- Updater tahan BOM pada `version.json`.
- Tidak ada perubahan strategi, UI, preset, lisensi, atau format Telegram.
- Versi **1.3.5**.

## Changelog V1.3.4

- Notifikasi Telegram saat entry Intraday benar-benar terjadi, untuk PAPER maupun LIVE DEMO/REAL.
- Pesan entry memuat pair, arah, entry, SL, TP1, TP2, dan tiket leg TP1/TP2.
- Versi **1.3.4**.

## Changelog V1.3.3

- Membersihkan modul Alpha yang tidak terpakai: `analytics.py`, `paper_sim.py`, dan `binance_feed.py`.
- `mt5_feed` / `mt5_mcp` tidak lagi bergantung pada `binance_feed`.
- Engine scan, zona, sinyal, paper lifecycle, dan UI tetap berjalan.
- Versi **1.3.3**.

## Changelog V1.3.2

- **Critical fix**: engine Intraday hanya mengeksekusi sinyal dari candle terakhir yang sudah close; sinyal historis lama tidak dipakai.
- Paper lifecycle sudah diuji: entry, TP1, TP2, dan SL.
- Versi **1.3.2**.

## Changelog V1.3.1

- **Preset risiko Intraday**: Konservatif, Moderat, Agresif, dan Custom.
- Semua parameter Intraday dapat diubah user: risk, max open, correlation cap, daily stop, spread, BE offset, BE commission/buffer, trailing ATR, deviation, magic, pair, dan news filter.
- Switch UI tidak reset/overlap; chart dan equity balance line dirapikan.
- README memakai screenshot UI Alpha Trade terbaru.
- Telegram 3 model diverifikasi: Scalping saja, Intraday saja, dan gabungan.
- Repo publik berganti nama menjadi **Alpha-Trade-Release**.
- Versi **1.3.1**.

## Changelog V1.3.0

- **Satu aplikasi, dua mode**: Scalping dan Intraday, dengan menu/tampilan yang berubah sesuai mode.
- **ARM per mode**; kedua engine boleh aktif bersamaan dengan magic/journal terpisah.
- **Intraday SMC CORE 9**: chart candle, zona supply/demand/FVG/OB, sinyal entry/SL/TP1/TP2, News, Zona & Risk, dan pengaturan khusus.
- Equity/calendar Intraday + toggle **Semua** untuk gabungan Scalping + Intraday.
- **Satu lisensi Alpha Trade** untuk semua mode.
- **Telegram satu bot** dengan 3 model laporan: Scalping saja, Intraday saja, atau gabungan saat keduanya ARMED.
- Export/share PNG di kedua mode; nomor WhatsApp dihapus dari gambar.
- Perbaikan UI: switch tidak reset/overlap, chart lebih bersih, dan equity punya garis horizontal balance.
- Nama aplikasi menjadi **Alpha Trade**; file rilis **AlphaTrade.exe**.

## Changelog V1.2.4

- Font share card diperbesar 2–3 px: judul, metrik, chart, footer, dan kalender.
- Jumlah trade dan nominal harian di kalender sekarang lebih terbaca.
- Badge akun otomatis **DEMO** atau **LIVE** mengikuti akun MT5 yang terhubung.
- Tidak ada perubahan pada logika sinyal, risk, atau pair universe.
- Versi **1.2.4**.

## Changelog V1.2.3

- Tombol export PNG sekarang membuka **preview** dulu, bukan langsung menyimpan.
- **Simpan sebagai**: pilih folder dan nama file sendiri lewat dialog Windows.
- **Simpan cepat**: simpan ke `data/exports` tanpa dialog.
- **Salin gambar** dan tombol **WhatsApp / Telegram / X**; gambar otomatis masuk clipboard, tinggal tempel (Ctrl+V).
- Share card didesain ulang: gradient background, glow, dot grid, hero P&L, kartu metrik, chart glow, heatmap kalender, dan watermark.
- Versi **1.2.3**.

## Changelog V1.2.2

- Pengaturan risk sekarang punya pilihan eksplisit **Fixed / Adaptive**.
- Input **Risk saat regime lemah** hanya tampil saat mode Adaptive dipilih.
- Mode Fixed memakai satu risk tetap (default 0,1%); mode Adaptive memakai risk strong + risk reduced yang bisa diatur user.
- Default tetap: risk 0,1%, max 12 posisi (2 per pair), session ALL.

## Changelog V1.2.1

- Default aplikasi disamakan dengan config live: **risk 0,1%** (adaptive off), **max 12 posisi** (**2 per pair**), **session ALL**.
- User tetap bisa mengubah risk, adaptive, max posisi, dan sesi di **Pengaturan** atau lewat Telegram.

## Changelog V1.2.0

- Filter **BB 0,50 + VWAP** pada entry EMA 9/21: buy hanya di paruh bawah upper band dan di atas VWAP; sell dicerminkan.
- Entry kedua **range Asia**: retracement 23,6–61,8% dari range 00:00–07:00, window 07:00–16:00, pin/engulf + H1 bias/regime + konfirmasi.
- **H1 lookahead fix**: bias/regime memakai H1 terakhir yang sudah close.
- Urutan konfirmasi 1 bar disamakan dengan harness backtest.
- **Export PNG**: klik tombol download untuk membuka **preview** share card 2160×2160; pilih **Simpan sebagai** (folder sendiri), **Simpan cepat**, **Salin gambar**, atau **bagikan ke WhatsApp/Telegram/X**. Desain kartu memakai gradient, glow, dot grid, metrik, dan watermark.
- Journal mencatat `entry_type` (ema/asia), `bb_pos`, `vwap`, dan `asia_hi/lo/retr`.
- Flag baru: `--bb-band-max`, `--no-vwap-filter`, `--no-asia-range`, `--asia-zone-lo`, `--asia-zone-hi`.
- Hasil backtest 2 bulan (12 pair): 142 trade, +16,58R, PF 1,34. Ini riset, bukan jaminan profit.
- Versi aplikasi dan halaman lisensi menjadi 1.2.0.

## Changelog V1.1.1

- Font dashboard diperbesar +2px agar lebih nyaman dibaca.
- Tombol **refresh** di header GUI.
- Indikator **Algo ON/OFF** + banner peringatan saat ARMED tetapi AutoTrading MT5 off.
- Sinyal & kondisi live: H1 bias `Up`/`Down`, ADX, slope, chop, spread, status, plus jam update.
- Console Windows Terminal lebih andal disembunyikan setelah dashboard; console tetap terlihat di gerbang lisensi agar error MT5 terbaca.
- Stabilitas WebView2: atribut API diprivatkan supaya tidak ada introspeksi COM dari thread salah.
- Versi aplikasi dan halaman lisensi menjadi 1.1.1.

## Changelog V1.1.0

- GUI neumorphism dark/light, responsive, resizable, sidebar drawer.
- Dashboard P&L, winrate, profit factor, drawdown, equity curve, kalender, posisi, sinyal, log.
- Riwayat trade + kalender interaktif + log view.
- Pair picker dari daftar broker (search + checkbox, maksimal 12).
- Gerbang lisensi dan update di dalam GUI.
- Indikator koneksi MT5 / AutoTrading off.
- Perbaikan konversi mata uang akun IDR (tidak lagi dikali kurs ganda).
- Perbaikan scroll riwayat harian di kalender.
- Icon aplikasi khusus (bukan logo Python).
- Backend log tampil saat load lalu otomatis tertutup.
- Telegram settings di GUI + perintah kontrol lengkap.