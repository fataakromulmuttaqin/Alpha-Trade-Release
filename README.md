# HFT-Alpha-Trade

**Scalper MT5 human-paced dengan GUI modern, guardrails berlapis, dan kontrol penuh via Telegram.**

**Versi 1.1.1** · **Free update** · Beli lisensi: **[WhatsApp +62 856-2712-193](https://wa.me/628562712193)**

> Distribusi dalam bentuk **executable Windows**. Source code tidak disertakan.
> Screenshot di bawah memakai **data demo**, bukan akun pengguna.

## Download & Jalankan

1. Download **`hft_alpha_trade.exe`** dari repo ini.
2. Letakkan di folder yang bisa ditulis (contoh: `D:\HFT-Alpha-Trade`), **bukan** `Program Files`.
3. Pastikan **MetaTrader 5** sudah terpasang, login, dan **Algo Trading ON** (`Ctrl+E`).
4. **Double-click `hft_alpha_trade.exe`**.
5. Backend log tampil saat load. Di gerbang lisensi console tetap terlihat agar error MT5 terbaca; setelah dashboard terbuka console otomatis disembunyikan dari layar dan taskbar.
6. Jika belum punya lisensi, window **Aktivasi Lisensi** muncul sebelum dashboard. Paste key `ATLIC1...` lalu klik **Aktifkan**.
7. Pilih pair dari **daftar pair broker** (bukan ketik manual), lalu klik **Simpan pair**.
8. Aktifkan switch **ARMED** di kanan atas bila ingin bot membuka posisi otomatis.

**Tidak perlu Python, pip, atau installer.** Cukup Windows 10/11 64-bit + MT5 + WebView2 (sudah bawaan Windows 10/11).

**File:** `hft_alpha_trade.exe` · **29.237.656 bytes** · **SHA-256** `13E3007A103344AE77EE28840CA62E0D3CDADFF55079716DDF39033B5E9C90DB`

## Tampilan

![Dashboard](https://raw.githubusercontent.com/fataakromulmuttaqin/HFT-Alpha-Trade-Release/assets/dashboard_dark.png)

![Light + Rupiah](https://raw.githubusercontent.com/fataakromulmuttaqin/HFT-Alpha-Trade-Release/assets/dashboard_light_idr.png)

![Aktivasi lisensi](https://raw.githubusercontent.com/fataakromulmuttaqin/HFT-Alpha-Trade-Release/assets/license_gate.png)

![Pilih pair](https://raw.githubusercontent.com/fataakromulmuttaqin/HFT-Alpha-Trade-Release/assets/pair_picker.png)

## Fitur GUI

- **Neumorphism dark & light**, palet 60-30-10. Hijau/merah hanya untuk P&L.
- **Responsif**: window menyesuaikan ukuran monitor, bisa di-resize manual (minimum 760×520). Di layar kecil sidebar menjadi drawer.
- **Dashboard lengkap**: net P&L, winrate, profit factor, max drawdown, total trade, P&L hari ini, kurva ekuitas, kalender harian, posisi terbuka, sinyal per pair, dan log live.
- **Tombol refresh** di header untuk memuat ulang data kapan saja.
- **Sinyal & kondisi live**: H1 bias (`Up`/`Down`), ADX, slope, chop, spread, dan status entry diperbarui tiap siklus; jam update ditampilkan di kartu sinyal.
- **Indikator Algo ON/OFF**: chip di header + banner peringatan jika mode **ARMED** tetapi AutoTrading MT5 mati.
- **Riwayat trade** dengan filter periode/pair + export CSV.
- **Kalender P&L** per hari (WIB); klik tanggal untuk melihat detail trade hari itu.
- **Log aktivitas** dengan filter level, pencarian, dan auto-scroll.
- **Pair picker**: daftar pair tradable dari broker, pencarian + checkbox, maksimal 12.
- **Indikator MT5**: pill kecil di header — **MT5 online**, **MT5 offline**, atau **AutoTrading off**.
- **Mata uang akun**: nominal mengikuti mata uang akun MT5 (USD/IDR). Toggle USD/IDR mengonversi dua arah memakai kurs terbaru.
- **Gerbang lisensi GUI** sebelum MT5/dashboard; satu lisensi berlaku untuk **Alpha-Trade + HFT-Alpha-Trade**.
- **Auto-update GUI**: cek versi baru, download, verifikasi SHA-256, restart otomatis. Gratis untuk pengguna lisensi.
- **Telegram di Pengaturan**: token/chat/user, interval report, tombol tes kirim.

## Strategi

- Sinyal M1 **EMA 9/21 pullback** dengan filter **H1 bias**.
- **Regime filter**: ADX H1, slope EMA21 H1, dan chop M1.
- **Anti-chase**: jarak harga dari EMA9 M1 dan stretch H1.
- **News filter**: blokir entry 15 menit sebelum / 10 menit sesudah rilis high-impact, dan flatten 2 menit sebelum rilis.
- **Partial TP 50% di +1R**, sisa posisi dikunci minimal +0.2R, lalu BE/trailing ATR.
- **Weak-entry exit**, **stagnation exit**, melawan trend H1, dan spread filter.
- **Adaptive risk**, extreme-trend cap, risk throttle setelah loss beruntun.
- **Human-paced**: batas entry per menit/jam, cooldown per pair, minimum hold.

## Guardrails

| Guardrail | Default |
|---|---:|
| Risk per trade | 0.2% (adaptive 0.1%) |
| Max posisi | 9 (3 per pair) |
| Daily stop | 2% |
| Peak trailing stop | 3% dari puncak hari |
| Max entry | 6/menit · 45/jam |
| Cooldown per pair | 45 detik |
| Loss beruntun | cooldown 15 menit + risk throttle |

Semua bisa diubah dari **Pengaturan** atau lewat Telegram.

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

- **1 lisensi untuk 2 program**: Alpha-Trade dan HFT-Alpha-Trade.
- Lisensi offline Ed25519, terikat ke akun MT5 saat verifikasi.
- UI menampilkan key tersensor + sisa masa aktif.
- Lisensi expired / akun MT5 tidak cocok / jam PC dimundurkan → aplikasi terkunci.

## Update

Buka **Pengaturan → Cek update**, atau biarkan aplikasi mengecek saat start. Jika ada versi baru:

- Tampil catatan rilis + pilihan **Nanti / Update sekarang**.
- Download EXE baru, verifikasi SHA-256, lalu restart otomatis.
- Data, lisensi, journal, dan konfigurasi Telegram tetap aman.

**Free update** untuk semua pengguna lisensi.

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

**HFT Alpha-Trade V1.1.1** · Free update · WhatsApp **+62 856-2712-193**
