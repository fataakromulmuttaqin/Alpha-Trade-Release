# HFT-Alpha-Trade

**Scalper MT5 human-paced dengan guardrails berlapis, regime filter, dan remote control Telegram.**

**Versi 1.0** · **Free update** · Beli lisensi: **[WhatsApp +62 856-2712-193](https://wa.me/628562712193)**

> Distribusi dalam bentuk **executable Windows** — source code tidak disertakan.

![Dashboard HFT-Alpha-Trade](https://raw.githubusercontent.com/fataakromulmuttaqin/HFT-Alpha-Trade-Release/assets/screenshot_ui.png)

## Isi repo

| File | Fungsi |
|---|---|
| **`hft_alpha_trade.exe`** | Aplikasi utama (Windows 64-bit, dependency sudah dibundel) |
| **`INSTALL_HFT.bat`** | Installer/checker Python, pip, dan requirements (`MetaTrader5`, `numpy`, `cryptography`) |
| `version.json` | Metadata versi untuk auto-update |

> Cukup **2 file utama**: `hft_alpha_trade.exe` + `INSTALL_HFT.bat`. File lain hanya metadata dan dokumentasi.

---

## Kenapa HFT-Alpha-Trade?

- **Human-paced, bukan latency arbitrage.** Sinyal hanya dari candle M1 yang sudah close, dengan pullback-resume EMA9/EMA21. Tidak ada feed-lag, spam order, atau chasing tick.
- **Satu arah dengan H1.** Entry M1 hanya boleh searah bias H1 (close vs EMA21 H1). Counter-trend difilter.
- **Regime-aware.** Hanya trading saat H1 trending: ADX, slope EMA21, dan chop M1 dicek sebelum entry.
- **Guardrails berlapis.** Rate limit, cooldown, min hold, spread guard, RR minimum, news filter, daily stop, peak trailing stop, loss throttle, dan circuit breaker perilaku.
- **Profit protection.** Partial TP 50% di +1R, lock sisa posisi, break-even, trailing ATR, weak-entry exit, dan stagnation exit.
- **Remote Telegram.** Report otomatis tiap jam, `/status`, `/arm`, `/standby`, `/report`, `/trades`, `/stats`, `/positions`.
- **UI CLI yang nyaman.** 5 tema, panel posisi + log, tampilan log penuh, tombol sesi, close-all, dan setup Telegram langsung dari dashboard.
- **Lisensi offline Ed25519.** Satu lisensi dapat dipakai untuk **Alpha-Trade dan HFT-Alpha-Trade**; key disimpan lokal dan UI menampilkan sisa masa berlaku.
- **Free update.** Setiap start, aplikasi mengecek versi terbaru dan memberi pilihan update.

---

## Fungsi utama

| Fungsi | Detail |
|---|---|
| **Sinyal** | Candle M1 closed. Trend EMA9 vs EMA21; entry saat pullback menyentuh zona EMA9 lalu close kembali searah trend dengan body ≥ 0.25×ATR. |
| **H1 Bias** | Entry hanya searah H1 (close vs EMA21 H1). |
| **Regime Filter** | ADX H1 ≥ 22, slope EMA21 ≥ 0.15×ATR / 5 bar, chop M1 ≤ 7 cross / 30 bar. |
| **Adaptive Risk** | 0.2% saat regime kuat, 0.1% saat marginal. Trend ekstrem (ADX ≥ 35 atau slope ≥ 0.45×ATR) otomatis di-cap ke 0.1%. |
| **Fresh Pullback** | Harga harus ≤ 0.6×ATR dari EMA9 saat entry — anti-chase. |
| **H1 Stretch** | Entry ditolak jika H1 sudah > 1.5×ATR dari EMA21 — anti late-trend. |
| **Spread Guard** | Spread ≤ 30% ATR, ≤ 2.5× median pair, dan ≤ 15% jarak SL. |
| **RR Minimum** | TP minimal 1.5× jarak SL. |
| **News Filter** | Blokir entry 15 menit sebelum dan 10 menit sesudah rilis high-impact. Posisi di-flatten 2 menit sebelum rilis. |
| **Partial TP** | Tutup 50% di +1R; sisa posisi dikunci minimal +0.2R. |
| **Weak-Entry Exit** | Jika belum mencapai +0.3R MFE setelah 3 menit dan profit ≤ +0.1R, posisi ditutup lebih awal. |
| **Stagnation Exit** | Posisi yang tidak berkembang 0.3×ATR dalam 5 menit ditutup (fallback). |
| **Manage** | BE di +0.8R, trailing 1.0×ATR di +1.2R, modify throttled. |
| **Reverse Close** | Tutup posisi hanya jika M1 flip **dan** bias H1 ikut berbalik. |
| **Daily Stop** | Equity turun 2% dari awal hari UTC → tutup semua & lock. |
| **Peak Trailing Stop** | Equity turun 3% dari puncak hari → tutup semua & lock. Puncak disimpan lintas restart. |
| **Risk Throttle** | 2 loss beruntun → risk di-cap 0.1% sampai ada win. 3 loss beruntun → pause 15 menit. |
| **Auto-update** | Cek `version.json` di repo saat start; update gratis, bisa pilih versi sekarang atau terbaru. |

---

## Guardrails default

| Limit | Default |
|---|---|
| Max posisi terbuka | **9** global, **3** per pair |
| Entry per menit / jam | **6 / 45** |
| Cooldown setelah close | **45 detik** per pair |
| Umur minimum posisi | **60 detik** |
| Order actions backstop | **20/menit** |
| Daily equity stop | **2%** dari awal hari UTC |
| Peak trailing stop | **3%** dari puncak hari |
| Consecutive losses | **3 → pause 15 menit** |
| Risk throttle | **2 loss → cap 0.1% sampai win** |
| News block | **15 menit sebelum / 10 menit sesudah** |
| News flatten | **2 menit sebelum rilis** |
| Session default | `london_ny` (bisa `all`, `london`, `newyork`, `tokyo`) |
| Slippage / deviation | **20 points** |
| Requote retry | 2×, 3 detik, anti-duplicate |

---

## Cara pakai

### 1. Kebutuhan

- **Windows 10/11 64-bit**
- **MetaTrader 5** sudah terpasang, login, dan **Algo Trading ON** (`Ctrl+E`)
- Di MT5: `Tools → Options → Expert Advisors` → **hilangkan centang** *Disable algorithmic trading via external Python API*
- Koneksi internet untuk Telegram, kalender berita, verifikasi jam lisensi, dan cek update

> Jalankan aplikasi dari folder yang bisa ditulis (Desktop/Documents), **bukan** `C:\Program Files`, karena folder `data/` dibuat di samping `.exe`.

### 2. Jalankan installer

Double-click **`INSTALL_HFT.bat`**.

- Installer mengecek **Python**, **pip**, dan requirements (`MetaTrader5`, `numpy`, `cryptography`).
- Jika semuanya sudah ada, installer menampilkan:
  **`[OK] Semua requirements sudah tersedia.`**
- Jika ada yang belum ada, installer memasangnya otomatis (Python 3.13, pip, dan package requirements).
- Setelah selesai, lanjut ke langkah berikutnya.

### 3. Jalankan aplikasi

- Double-click **`hft_alpha_trade.exe`**.
- Kalau ingin melihat pesan error saat start, buka Command Prompt di folder ini lalu jalankan:
  ```bat
  hft_alpha_trade.exe
  ```

### 4. Lisensi (first run)

Layar pertama adalah input lisensi:

1. Paste key `ATLIC1...`, tekan Enter.
2. Jika lisensi Alpha-Trade sudah aktif di PC yang sama, cukup tekan **Enter** untuk memakainya.
3. Key disimpan lokal; run berikutnya tidak menanyakan lagi.
4. Dashboard menampilkan cuplikan key tersensor + sisa masa berlaku.

![License screen](https://raw.githubusercontent.com/fataakromulmuttaqin/HFT-Alpha-Trade-Release/assets/screenshot_license.png)

### 5. Setup Telegram (opsional, first run)

Setelah lisensi, layar setup Telegram muncul. Boleh dilewati dengan Enter.

- Isi **Token Bot**, **Chat ID**, dan **User ID**.
- Input kosong = nilai lama dipertahankan; nilai baru otomatis menggantikan.
- Token diketik tersembunyi (paste tetap bisa).
- Bisa dibuka lagi kapan saja dengan tombol **`G`** di dashboard, atau:
  ```bat
  hft_alpha_trade.exe --telegram-setup
  ```

![Telegram setup](https://raw.githubusercontent.com/fataakromulmuttaqin/HFT-Alpha-Trade-Release/assets/screenshot_telegram.png)

### 6. Pilih pair

Picker membaca seluruh simbol tradable broker dan mendukung alias (`XAUUSD` → `XAUUSDm`, dst).

| Key | Fungsi |
|:---:|---|
| `↑` `↓` `PgUp` `PgDn` | Pindah kursor |
| Ketik huruf | Filter simbol (`xau`, `eur`, `btc`, ...) |
| `Backspace` | Hapus filter |
| `Space` | Pilih / lepas pair (maks 12) |
| `A` | Pilih semua yang terlihat |
| `Enter` | Mulai |
| `Esc` | Keluar |

### 7. ARM

Default **STANDBY** — belum ada order sebelum di-arm.

- Tekan **`A`** untuk ARM / STANDBY.
- Atau jalankan dengan `--arm`:

```bat
hft_alpha_trade.exe --symbols XAUUSD,EURUSD --session london_ny --arm
```

---

## Keyboard dashboard

| Key | Fungsi |
|:---:|---|
| `A` | ARM / STANDBY (clear latch daily/peak stop; baseline & peak hari tetap) |
| `S` | Ganti sesi: `LONDON → US → ALL → LDN-NY` |
| `T` | Ganti tema: `dusk → sage → ember → ocean → mono` (tersimpan) |
| `L` | Tampilan log penuh (pesan di-wrap, tidak terpotong) |
| `G` | Setup Telegram (token / chat ID / user ID) |
| `C` `C` | Tutup semua posisi — tekan dua kali dalam 10 detik |
| `Q` | Keluar (SL/TP broker tetap aktif) |

---

## Telegram

Bot mengirim **report otomatis tiap 60 menit** dan menerima perintah manual.

| Perintah | Fungsi |
|---|---|
| `/status` | Akun, equity, P/L harian, peak DD, lisensi, posisi, sinyal, guard |
| `/arm` | ARM — aktifkan eksekusi (re-arm setelah daily/peak stop) |
| `/standby` | STANDBY — jeda entry baru; posisi existing tetap dikelola |
| `/report` atau `/report 6` | Report detail 24 jam (atau N jam terakhir) |
| `/trades` atau `/trades 20` | N trade terakhir + PnL/R/alasan close |
| `/stats` | Statistik all-time, per pair, alasan close |
| `/positions` | Posisi terbuka + P/L dan R saat ini |
| `/help` | Daftar perintah |

Hanya **user_id** yang dikonfigurasi yang bisa memberi perintah.

---

## Lisensi

- Format: `ATLIC1.xxxxx.yyyyy` (Ed25519, offline).
- **1 lisensi untuk 2 program:** Alpha-Trade dan HFT-Alpha-Trade.
- Disimpan di `data/license.key` + backup `%LOCALAPPDATA%/HFT-Alpha-Trade/license.key`.
- UI menampilkan cuplikan key tersensor (mis. `ATLIC1.eyJidXllc…-UCg`) dan sisa hari.
- Lisensi expired, akun MT5 tidak cocok, atau jam PC dimundurkan → aplikasi terkunci dengan alasan jelas.
- **Free update** selama masa lisensi.

### Pilihan paket lisensi

| Paket | Masa aktif |
|---|---|
| **7 hari** | 7 hari |
| **15 hari** | 15 hari |
| **1 bulan** | 30 hari |
| **3 bulan** | 90 hari |
| **6 bulan** | 180 hari |
| **12 bulan** | 365 hari |

**Harga & pembelian:** WhatsApp **[+62 856-2712-193](https://wa.me/628562712193)**  
Atau langsung: **https://wa.me/628562712193**

Untuk mengganti lisensi: hapus `data/license.key` dan backup-nya, lalu jalankan ulang.

---

## Update gratis & auto-update

- Setiap start, `hft_alpha_trade.exe` mengecek `version.json` di repo publik.
- Jika ada versi lebih baru, muncul pilihan:
  - **`[1]`** pakai versi sekarang
  - **`[2]`** update sekarang (disarankan)
- Update mengunduh exe baru, memverifikasi **SHA-256**, mengganti exe, lalu restart otomatis.
- **Data, lisensi, dan konfigurasi Telegram tetap aman** (folder `data/` tidak dihapus).
- Update **gratis** untuk semua pengguna lisensi.
- Untuk melewati cek update: `hft_alpha_trade.exe --no-update`

---

## Changelog

### V1.0 — 2026-12-05

Rilis publik pertama:

- Human-paced M1 scalping + H1 bias + regime filter (ADX, slope, chop).
- Entry filter: spread, RR minimum, fresh pullback, H1 stretch, anti-chase.
- News filter 15 menit sebelum / 10 menit sesudah + flatten 2 menit sebelum rilis.
- Partial TP 50% di +1R, lock sisa posisi +0.2R, BE, dan trailing ATR.
- Weak-entry exit dan stagnation exit.
- Adaptive risk 0.2% / 0.1%, extreme-trend cap, risk throttle setelah loss.
- Daily stop 2% dan peak trailing stop 3% (persisten lintas restart).
- Telegram report otomatis, remote `/arm` / `/standby`, dan setup UI (`G`).
- Lisensi offline Ed25519, 1 lisensi untuk 2 program, cuplikan key + sisa hari.
- Auto-update gratis + installer requirements.
- UI CLI 5 tema, panel posisi + log, log penuh, close-all, session switch.

---

## Troubleshooting

| Masalah | Solusi |
|---|---|
| **`10027` / AutoTrading OFF** | Aktifkan Algo Trading di MT5 (`Ctrl+E`). Bot pause dan lanjut otomatis. |
| **Jendela terasa macet** | `Alt+Space` → `N` (minimize) / `M` (move), atau `Win+Down`. `F11` fullscreen di Windows Terminal. QuickEdit otomatis dimatikan saat dashboard. |
| **Telegram tidak mengirim** | Jalankan `/start` ke bot, pastikan Chat ID dan User ID benar. Setup ulang dengan `G` atau `hft_alpha_trade.exe --telegram-setup`. |
| **Lisensi ditolak** | Cek masa berlaku, akun MT5, dan jam PC (set otomatis). |
| **Simbol tidak muncul** | Hanya simbol dengan `trade_mode = FULL` yang ditampilkan. Cek *Specification* di MT5. |
| **Update gagal** | Tutup aplikasi, pastikan folder bisa ditulis, lalu jalankan ulang. Atau unduh exe terbaru manual dari repo. |
| **Installer gagal install Python** | Install manual dari https://python.org/downloads/ (centang *Add Python to PATH*), lalu jalankan `INSTALL_HFT.bat` lagi. |
| **MT5 Python API disabled** | `Tools → Options → Expert Advisors` → hilangkan centang *Disable algorithmic trading via external Python API*. |

---

## Catatan keamanan

- Default **DEMO-only**; akun real ditolak kecuali dijalankan dengan `--real`.
- SL/TP dipasang di broker; menutup aplikasi tidak menghapus proteksi.
- Source code tidak disertakan. Executable didistribusikan untuk pengguna berlisensi; jangan redistribusikan tanpa izin.
- File `data/` (lisensi, state, jurnal, konfigurasi Telegram) bersifat lokal dan tidak disertakan di repo.

---

## Disclaimer

> Trading forex, gold, indices, dan CFD dengan leverage memiliki risiko tinggi.
> Tidak ada jaminan profit. Uji di **akun demo** terlebih dahulu, gunakan risiko yang wajar, dan patuhi ketentuan broker.
