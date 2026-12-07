# Alpha Trade

**Aplikasi MT5 dual-mode â€” Scalping & Intraday â€” dengan GUI modern, guardrails berlapis, dan kontrol penuh via Telegram.**

[![Download](https://img.shields.io/badge/Download-AlphaTrade.exe-2ea44f?logo=github)](https://github.com/fataakromulmuttaqin/Alpha-Trade-Release/releases/latest)

**Versi 1.3.5** Â· **Free update** Â· Beli lisensi: **[WhatsApp +62 856-2712-193](https://wa.me/628562712193)**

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

**File:** `AlphaTrade.exe` Â· **89,810,724 bytes** Â· **SHA-256** `D0EE0DD04949D194D46B77AAB1508CBB5609803089CAEF2A0F69A2EB942E66D7`

## Tampilan

![Scalping Dashboard](docs/screens/alpha_scalping.png)

![Intraday Trading](docs/screens/alpha_intraday_trading.png)

![Intraday Dashboard â€” gabungan Scalping + Intraday](docs/screens/alpha_intraday_dashboard.png)

![News & Kalender Ekonomi](docs/screens/alpha_news.png)

![Zona & Risk](docs/screens/alpha_zones.png)

![Pengaturan Intraday + preset risiko](docs/screens/alpha_intraday_settings.png)

## Fitur GUI

- **Neumorphism dark & light**, palet 60-30-10. Hijau/merah hanya untuk P&L.
- **Responsif**: window menyesuaikan ukuran monitor, bisa di-resize manual (minimum 760Ã—520). Di layar kecil sidebar menjadi drawer.
- **Dual mode**: pilih **Scalping** atau **Intraday** di sidebar; tiap mode punya ARMED/STANDBY sendiri dan boleh aktif bersamaan.
- **Dashboard lengkap**: net P&L, winrate, profit factor, max drawdown, total trade, P&L hari ini, kurva ekuitas, kalender harian, posisi terbuka, sinyal per pair, dan log live.
- **Intraday**: chart candle, zona supply/demand/FVG/OB, News, Zona & Risk, dan Pengaturan Intraday; equity/calendar dengan toggle **Semua**.
- **Preset risiko Intraday**: **Konservatif / Moderat / Agresif / Custom**; semua parameter tetap bisa diubah manual.
- **Export PNG**: tersedia di Scalping dan Intraday â€” preview share card 2160Ã—2160, **Simpan sebagai**, simpan cepat, salin gambar, dan share WhatsApp/Telegram/X. Nomor WhatsApp tidak lagi dicetak di gambar.
- **Tombol refresh** di header untuk memuat ulang data kapan saja.
- **Sinyal & kondisi live**: H1 bias (`Up`/`Down`), ADX, slope, chop, spread, dan status entry diperbarui tiap siklus; jam update ditampilkan di kartu sinyal.
- **Indikator Algo ON/OFF**: chip di header + banner peringatan jika mode **ARMED** tetapi AutoTrading MT5 mati.
- **Riwayat trade** dengan filter periode/pair + export CSV.
- **Kalender P&L** per hari (WIB); klik tanggal untuk melihat detail trade hari itu.
- **Log aktivitas** dengan filter level, pencarian, dan auto-scroll.
- **Pair picker**: daftar pair tradable dari broker, pencarian + checkbox, maksimal 12.
- **Indikator MT5**: pill kecil di header â€” **MT5 online**, **MT5 offline**, atau **AutoTrading off**.
- **Mata uang akun**: nominal mengikuti mata uang akun MT5 (USD/IDR). Toggle USD/IDR mengonversi dua arah memakai kurs terbaru.
- **Gerbang lisensi GUI** sebelum MT5/dashboard; satu lisensi **Alpha Trade** berlaku untuk mode **Scalping & Intraday**.
- **Auto-update GUI**: cek versi baru, download, verifikasi SHA-256, restart otomatis. Gratis untuk pengguna lisensi.
- **Mode risk Fixed / Adaptive** di Pengaturan; input risk regime lemah muncul saat Adaptive dipilih.
- **Telegram di Pengaturan**: token/chat/user, interval report, tombol tes kirim.

## Strategi

- Sinyal M1 **EMA 9/21 pullback** dengan filter **H1 bias**, **BB 0,50**, dan **VWAP**.
- **Anti-chase**: harga tidak boleh terlalu jauh dari EMA9, dan close harus di paruh bawah upper band (buy) / paruh atas lower band (sell).
- **Entry kedua range Asia**: retracement 23,6â€“61,8% dari range 00:00â€“07:00, hanya 07:00â€“16:00, dengan pin/engulf + konfirmasi.
- **Regime filter**: ADX H1 â‰¥ 24, slope EMA21 H1 â‰¥ 0,18Ã—ATR, dan chop M1 â‰¤ 5 cross/30 bar.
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
| Max entry | 6/menit Â· 45/jam |
| Cooldown per pair | 45 detik |
| Loss beruntun | cooldown 15 menit + risk throttle |

> Default aplikasi: risk **0,1%** (adaptive off), max **12** posisi (**2** per pair), session **ALL**.
>
> Semua default bisa diubah di **Pengaturan** atau lewat Telegram.


## Telegram

Setup di **Pengaturan â†’ Telegram**: isi bot token, chat ID, user ID, lalu **Simpan** dan **Tes kirim**.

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
- Lisensi expired / akun MT5 tidak cocok / jam PC dimundurkan â†’ aplikasi terkunci.

## Update

Buka **Pengaturan â†’ Cek update**, atau biarkan aplikasi mengecek saat start. Jika ada versi baru:

- Tampil catatan rilis + pilihan **Nanti / Update sekarang**.
- Download EXE baru, verifikasi SHA-256, lalu restart otomatis.
- Data, lisensi, journal, dan konfigurasi Telegram tetap aman.

**Free update** untuk semua pengguna lisensi.

## Release & Changelog

- Versi terbaru: **1.3.5**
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

**Alpha Trade V1.3.5** Â· Free update Â· WhatsApp **+62 856-2712-193**

