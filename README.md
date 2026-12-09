# Alpha Trade

**Aplikasi MT5 dual-mode — Scalping & Intraday — dengan GUI modern, guardrails berlapis, dan kontrol penuh via Telegram.**

[![Download](https://img.shields.io/badge/Download-AlphaTrade.exe-2ea44f?logo=github)](https://github.com/fataakromulmuttaqin/Alpha-Trade-Release/releases/latest)

**Versi 1.4.16** · **Free update** · Beli lisensi: **[WhatsApp +62 856-2712-193](https://wa.me/628562712193)**

> Distribusi dalam bentuk **executable Windows**. Source code tidak disertakan.
> Screenshot di bawah memakai **data demo**, bukan akun pengguna.

## Download & Jalankan

1. Download **`AlphaTrade.exe`** dari halaman **[Releases](https://github.com/fataakromulmuttaqin/Alpha-Trade-Release/releases/latest)**.
2. Letakkan di folder yang bisa ditulis (contoh: `D:\Alpha-Trade`), **bukan** `Program Files`.
3. Pastikan **MetaTrader 5** sudah terpasang, login, dan **Algo Trading ON** (`Ctrl+E`).
4. **Double-click `AlphaTrade.exe`**.
5. Backend log tampil saat load. Di gerbang lisensi console tetap terlihat agar error MT5 terbaca; setelah dashboard terbuka console otomatis disembunyikan dari layar dan taskbar.
6. Jika belum punya lisensi, window **Aktivasi Lisensi** muncul sebelum dashboard. Paste key `ATLIC1...` lalu klik **Aktifkan**.
7. Pilih pair dari **daftar pair broker** (bukan ketik manual), lalu klik **Simpan pair**.
8. Aktifkan switch **ARMED** di kanan atas bila ingin bot membuka posisi otomatis.

**Tidak perlu Python, pip, atau installer.** Cukup Windows 10/11 64-bit + MT5 + WebView2 (sudah bawaan Windows 10/11).

**File:** `AlphaTrade.exe` · **89,988,531 bytes** · **SHA-256** `BF6C678EA32E8C3F9E90BBD347EDCE50FE74DD3556618034007E2D4FADDA669D`

## Tampilan

![Scalping Dashboard](docs/screens/alpha_scalping.png)

![Intraday Trading](docs/screens/alpha_intraday_trading.png)

![Intraday Dashboard — gabungan Scalping + Intraday](docs/screens/alpha_intraday_dashboard.png)

![News & Kalender Ekonomi](docs/screens/alpha_news.png)

![Zona & Risk](docs/screens/alpha_zones.png)

![Pengaturan Intraday + preset risiko](docs/screens/alpha_intraday_settings.png)

## Engine Scalping — Alpha Trade vs SMC Confluence

Mulai **V1.4.16**, engine Scalping diganti lewat switch di **Pengaturan Algo → Engine Scalping**:

- **OFF = Alpha Trade** — engine default: EMA9/21 pullback M1 + range Asia + filter H1/regime.
- **ON = SMC Confluence** — engine demo-only: SMC no-sweep H1 + konfirmasi S&O, SL zona/sweep, TP 2R, satu posisi per pair.

| Alpha Trade (OFF) | SMC Confluence (ON) |
|---|---|
| ![Engine Alpha Trade](docs/screens/engine_switch_alpha.png) | ![Engine SMC Confluence](docs/screens/engine_switch_smc.png) |

![Pengaturan Algo — switch engine dan statistik per engine](docs/screens/engine_settings_page.png)

Switch hanya bisa diubah saat Scalping **STANDBY** dan tidak ada posisi terbuka. SMC Confluence ditolak di akun real. Statistik per engine tampil di kartu engine, dan riwayat trade diberi tag **Alpha** atau **SMC**.

![Riwayat trade dengan tag engine](docs/screens/history_engine_tags.png)

## Fitur GUI

- **Neumorphism dark & light**, palet 60-30-10. Hijau/merah hanya untuk P&L.
- **Responsif**: window menyesuaikan ukuran monitor, bisa di-resize manual (minimum 760×520). Di layar kecil sidebar menjadi drawer.
- **Dual mode**: pilih **Scalping** atau **Intraday** di sidebar; tiap mode punya ARMED/STANDBY sendiri dan boleh aktif bersamaan.
- **Engine switch Scalping**: **Alpha Trade** atau **SMC Confluence** (demo-only), lengkap dengan statistik per engine dan tag riwayat.
- **Rekonsiliasi close broker**: posisi yang ditutup manual di MT5 atau otomatis saat restart tetap masuk journal dan statistik, termasuk deal exit bermagic 0.
- **Dashboard lengkap**: net P&L, winrate, profit factor, max drawdown, total trade, P&L hari ini, kurva ekuitas, kalender harian, posisi terbuka, sinyal per pair, dan log live.
- **Intraday**: chart candle, zona, News, Zona & Risk, dan Pengaturan Intraday; equity/calendar dengan toggle **Semua**.
- **Preset risiko Intraday**: **Konservatif / Moderat / Agresif / Custom**; semua parameter tetap bisa diubah manual.
- **Export PNG**: tersedia di Scalping dan Intraday — preview share card 2160×2160, **Simpan sebagai**, simpan cepat, salin gambar, dan share WhatsApp/Telegram/X. Nomor WhatsApp tidak lagi dicetak di gambar.
- **Tombol refresh** di header untuk memuat ulang data kapan saja.
- **Sinyal & kondisi live**: status sinyal dan kondisi pasar diperbarui tiap siklus; jam update ditampilkan di kartu sinyal.
- **Market Regime**: panel ringkas per pair dengan label TRENDING UP / DOWN, SIDEWAYS, MIXED, atau CHOPPY, plus ringkasan jumlah regime di dashboard.
- **Asia range**: zona retracement bisa diatur; default 0,236–0,618, preferensi hasil optimasi 0,236–0,750.
- **Indikator Algo ON/OFF**: chip di header + banner peringatan jika mode **ARMED** tetapi AutoTrading MT5 mati.
- **Riwayat trade** dengan filter periode/pair + export CSV.
- **Intraday journal & log**: halaman Riwayat, Kalender, dan Log khusus Intraday; filter, export CSV, dan log sinyal/entry/close/status engine.
- **Kalender P&L** per hari (WIB); klik tanggal untuk melihat detail trade hari itu.
- **Log aktivitas** dengan filter level, pencarian, dan auto-scroll.
- **Pair picker**: daftar pair tradable dari broker, pencarian + checkbox, maksimal 12.
- **Indikator MT5**: pill kecil di header — **MT5 online**, **MT5 offline**, atau **AutoTrading off**.
- **Mata uang akun**: nominal mengikuti mata uang akun MT5 (USD/IDR). Toggle USD/IDR mengonversi dua arah memakai kurs terbaru.
- **Gerbang lisensi GUI** sebelum MT5/dashboard; satu lisensi **Alpha Trade** berlaku untuk mode **Scalping & Intraday**.
- **Auto-update GUI**: cek versi baru, download, verifikasi SHA-256, restart otomatis. Gratis untuk pengguna lisensi.
- **Pengaturan Algo**: 45 parameter Scalping bisa diubah user: pair, sesi, risk, SL/TP, filter arah, spread, news, exit, dan batas eksekusi.
- **Reset default**: satu tombol mengembalikan seluruh parameter algo ke tuning Alpha Trade. Pair dan konfigurasi teknis tidak diubah.
- **Mode risk Fixed / Adaptive** di Pengaturan Algo; input risk tambahan muncul saat Adaptive dipilih.
- **Telegram di Pengaturan**: token/chat/user, interval report, tombol tes kirim.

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
/pairs /theme /currency /closeall confirm
/quality /shadow /help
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

## Release & Changelog

- Versi terbaru: **1.4.16**
- Download EXE: **[GitHub Releases](https://github.com/fataakromulmuttaqin/Alpha-Trade-Release/releases/latest)**
- Changelog lengkap: **[CHANGELOG.md](CHANGELOG.md)** atau halaman **Releases**.
- Setiap rilis menyertakan `AlphaTrade.exe` sebagai asset yang bisa langsung diunduh.
- Auto-update memakai asset rilis yang sama dan memverifikasi SHA-256.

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

**Alpha Trade V1.4.16** · Free update · WhatsApp **+62 856-2712-193**

