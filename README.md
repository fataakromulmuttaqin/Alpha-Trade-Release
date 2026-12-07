# Alpha Trade

**Aplikasi MT5 dual-mode — Scalping & Intraday — dengan GUI modern, guardrails berlapis, dan kontrol penuh via Telegram.**

**Versi 1.3.4** · **Free update** · Beli lisensi: **[WhatsApp +62 856-2712-193](https://wa.me/628562712193)**

> Distribusi dalam bentuk **executable Windows**. Source code tidak disertakan.
> Screenshot di bawah memakai **data demo**, bukan akun pengguna.

## Download & Jalankan

1. Download **`AlphaTrade.exe`** dari repo ini.
2. Letakkan di folder yang bisa ditulis (contoh: `D:\Alpha-Trade`), **bukan** `Program Files`.
3. Pastikan **MetaTrader 5** sudah terpasang, login, dan **Algo Trading ON** (`Ctrl+E`).
4. **Double-click `AlphaTrade.exe`**.
5. Backend log tampil saat load. Di gerbang lisensi console tetap terlihat agar error MT5 terbaca; setelah dashboard terbuka console otomatis disembunyikan dari layar dan taskbar.
6. Jika belum punya lisensi, window **Aktivasi Lisensi** muncul sebelum dashboard. Paste key `ATLIC1...` lalu klik **Aktifkan**.
7. Pilih pair dari **daftar pair broker** (bukan ketik manual), lalu klik **Simpan pair**.
8. Aktifkan switch **ARMED** di kanan atas bila ingin bot membuka posisi otomatis.

**Tidak perlu Python, pip, atau installer.** Cukup Windows 10/11 64-bit + MT5 + WebView2 (sudah bawaan Windows 10/11).

**File:** `AlphaTrade.exe` · **89,809,566 bytes** · **SHA-256** `D780D2AA0F90DF91208AC7BF1304CD1CF527999E8E4C2063E7840F0CFC606661`

## Tampilan

![Scalping Dashboard](docs/screens/alpha_scalping.png)

![Intraday Trading](docs/screens/alpha_intraday_trading.png)

![Intraday Dashboard — gabungan Scalping + Intraday](docs/screens/alpha_intraday_dashboard.png)

![News & Kalender Ekonomi](docs/screens/alpha_news.png)

![Zona & Risk](docs/screens/alpha_zones.png)

![Pengaturan Intraday + preset risiko](docs/screens/alpha_intraday_settings.png)

## Fitur GUI

- **Neumorphism dark & light**, palet 60-30-10. Hijau/merah hanya untuk P&L.
- **Responsif**: window menyesuaikan ukuran monitor, bisa di-resize manual (minimum 760×520). Di layar kecil sidebar menjadi drawer.
- **Dual mode**: pilih **Scalping** atau **Intraday** di sidebar; tiap mode punya ARMED/STANDBY sendiri dan boleh aktif bersamaan.
- **Dashboard lengkap**: net P&L, winrate, profit factor, max drawdown, total trade, P&L hari ini, kurva ekuitas, kalender harian, posisi terbuka, sinyal per pair, dan log live.
- **Intraday**: chart candle, zona supply/demand/FVG/OB, News, Zona & Risk, dan Pengaturan Intraday; equity/calendar dengan toggle **Semua**.
- **Preset risiko Intraday**: **Konservatif / Moderat / Agresif / Custom**; semua parameter tetap bisa diubah manual.
- **Export PNG**: tersedia di Scalping dan Intraday — preview share card 2160×2160, **Simpan sebagai**, simpan cepat, salin gambar, dan share WhatsApp/Telegram/X. Nomor WhatsApp tidak lagi dicetak di gambar.
- **Tombol refresh** di header untuk memuat ulang data kapan saja.
- **Sinyal & kondisi live**: H1 bias (`Up`/`Down`), ADX, slope, chop, spread, dan status entry diperbarui tiap siklus; jam update ditampilkan di kartu sinyal.
- **Indikator Algo ON/OFF**: chip di header + banner peringatan jika mode **ARMED** tetapi AutoTrading MT5 mati.
- **Riwayat trade** dengan filter periode/pair + export CSV.
- **Kalender P&L** per hari (WIB); klik tanggal untuk melihat detail trade hari itu.
- **Log aktivitas** dengan filter level, pencarian, dan auto-scroll.
- **Pair picker**: daftar pair tradable dari broker, pencarian + checkbox, maksimal 12.
- **Indikator MT5**: pill kecil di header — **MT5 online**, **MT5 offline**, atau **AutoTrading off**.
- **Mata uang akun**: nominal mengikuti mata uang akun MT5 (USD/IDR). Toggle USD/IDR mengonversi dua arah memakai kurs terbaru.
- **Gerbang lisensi GUI** sebelum MT5/dashboard; satu lisensi **Alpha Trade** berlaku untuk mode **Scalping & Intraday**.
- **Auto-update GUI**: cek versi baru, download, verifikasi SHA-256, restart otomatis. Gratis untuk pengguna lisensi.
- **Mode risk Fixed / Adaptive** di Pengaturan; input risk regime lemah muncul saat Adaptive dipilih.
- **Telegram di Pengaturan**: token/chat/user, interval report, tombol tes kirim.

## Strategi

- Sinyal M1 **EMA 9/21 pullback** dengan filter **H1 bias**, **BB 0,50**, dan **VWAP**.
- **Anti-chase**: harga tidak boleh terlalu jauh dari EMA9, dan close harus di paruh bawah upper band (buy) / paruh atas lower band (sell).
- **Entry kedua range Asia**: retracement 23,6–61,8% dari range 00:00–07:00, hanya 07:00–16:00, dengan pin/engulf + konfirmasi.
- **Regime filter**: ADX H1 ≥ 24, slope EMA21 H1 ≥ 0,18×ATR, dan chop M1 ≤ 5 cross/30 bar.
- **News filter**: blokir entry 15 menit sebelum / 10 menit sesudah rilis high-impact, dan flatten 2 menit sebelum rilis.
- **Partial TP 50% di +1R**, sisa posisi dikunci minimal +0.2R, lalu BE/trailing ATR.
- **Weak-entry exit**, **stagnation exit**, melawan trend H1, dan spread filter.
- **Risk 0,1% fixed** (adaptive bisa diaktifkan), extreme-trend cap, risk throttle setelah loss beruntun.
- **Human-paced**: batas entry per menit/jam, cooldown per pair, minimum hold.

## Guardrails

| Guardrail | Default |
|---|---:|
| Risk per trade | 0.1% (fixed; adaptive off) |
| Max posisi | 12 (2 per pair) |
| Session | ALL |
| Daily stop | 2% |
| Peak trailing stop | 3% dari puncak hari |
| Max entry | 6/menit · 45/jam |
| Cooldown per pair | 45 detik |
| Loss beruntun | cooldown 15 menit + risk throttle |

> Default aplikasi: risk **0,1%** (adaptive off), max **12** posisi (**2** per pair), session **ALL**.
>
> Semua default bisa diubah di **Pengaturan** atau lewat Telegram.


## Telegram

Setup di **Pengaturan → Telegram**: isi bot token, chat ID, user ID, lalu **Simpan** dan **Tes kirim**.

Perintah utama:

```text
/status /arm /standby /report /trades /stats /positions
/calendar /logs /settings
/session /risk /risklow /adaptive /partial /news
/daily /peak /maxopen /maxpair /interval
/pairs /theme /currency /closeall confirm /help
```

Perubahan `/theme` dan `/currency` langsung terlihat di GUI. Perubahan setting tersimpan dan dipakai lagi saat restart.

## Lisensi & Harga

| Paket | Masa aktif |
|---|---|
| 7 hari | 7 hari |
| 15 hari | 15 hari |
| 1 bulan | 30 hari |
| 3 bulan | 90 hari |
| 6 bulan | 180 hari |
| 12 bulan | 365 hari |

**Pembelian via WhatsApp:** **[+62 856-2712-193](https://wa.me/628562712193)**

- **1 lisensi untuk 2 mode**: Scalping dan Intraday, dengan satu layar aktivasi Alpha Trade.
- Lisensi offline Ed25519, terikat ke akun MT5 saat verifikasi.
- UI menampilkan key tersensor + sisa masa aktif.
- Lisensi expired / akun MT5 tidak cocok / jam PC dimundurkan → aplikasi terkunci.

## Update

Buka **Pengaturan → Cek update**, atau biarkan aplikasi mengecek saat start. Jika ada versi baru:

- Tampil catatan rilis + pilihan **Nanti / Update sekarang**.
- Download EXE baru, verifikasi SHA-256, lalu restart otomatis.
- Data, lisensi, journal, dan konfigurasi Telegram tetap aman.

**Free update** untuk semua pengguna lisensi.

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

## Troubleshooting

| Masalah | Solusi |
|---|---|
| GUI tidak terbuka | Pastikan WebView2 Runtime terpasang (biasanya sudah di Windows 10/11). |
| MT5 offline | Buka MT5, login, dan nyalakan **Algo Trading** (`Ctrl+E`). |
| Lisensi ditolak | Pastikan key benar, akun MT5 sesuai, dan jam PC tidak dimundurkan. |
| Telegram tidak mengirim | Jalankan `/start` ke bot, cek Chat ID/User ID di Pengaturan, lalu **Tes kirim**. |
| Pair tidak muncul | Refresh daftar pair di Pengaturan; pastikan pair tradable di Market Watch. |
| Ingin lihat log | **Log aktivitas** di sidebar, atau buka folder `data/logs`. |

## Catatan

- Aplikasi ini alat bantu eksekusi, **bukan jaminan profit**. Trading memiliki risiko.
- Selalu uji di akun demo sebelum akun real.
- Jangan tutup aplikasi saat posisi terbuka tanpa memastikan SL/TP broker sudah aktif.
- Source code tidak disertakan dalam distribusi publik.

---

**Alpha Trade V1.3.4** · Free update · WhatsApp **+62 856-2712-193**
