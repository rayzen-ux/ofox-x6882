# OrangeFox X6882

Device tree OrangeFox Recovery untuk **Infinix X6882 / MT6789**, dibangun dari
referensi TWRP exact-device:

- `jvaswb/twrp-device_infinix_Infinix-X6882` (branch `fox_12.1`)
- `RapStuff/android_device_tecno_kj7-recovery` (branch `fox_16.0`) sebagai
  referensi struktur OrangeFox MT6789

Target build awal: **OrangeFox 12.1 untuk kernel stock 5.10.237**, karena repo
TWRP X6882 menyediakan set modul exact-device yang lengkap.

## Isi repo

- `device/infinix/Infinix-X6882/` — device tree siap build
- `.github/workflows/build.yml` — workflow GitHub Actions
- `prebuilt/dtb.img` — DTB stock X6882
- Modul 5.10.237 exact X6882 di `recovery/root/lib/modules/`

## Build lewat GitHub Actions

1. Push repo ini ke GitHub.
2. Buka tab **Actions** → **Build OrangeFox X6882** → **Run workflow**.
3. Pilih runner:
   - `ubuntu-22.04` untuk mencoba GitHub-hosted runner.
   - Label runner besar buatan sendiri, misalnya `ofox-large`, untuk build
     yang reliabel.
4. Download artifact `OrangeFox-X6882-vendor_boot`.

## Kebutuhan runner

Build OrangeFox penuh membutuhkan resource yang cukup besar. Disarankan:

- Linux x86_64
- Minimal 8 GB RAM (16 GB lebih nyaman)
- Minimal 100 GB disk kosong
- Koneksi internet stabil untuk `repo sync`

GitHub-hosted runner standar sering kehabisan disk. Jika build gagal karena
kapasitas, gunakan self-hosted runner atau cloud VM dengan label `ofox-large`.

## Build lokal (opsional)

```bash
export PATH="$HOME/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"
git clone https://gitlab.com/OrangeFox/sync.git sync
cd sync
./orangefox_sync.sh --branch 12.1 --path "$PWD/../fox"

cd ..
mkdir -p fox/device/infinix
cp -a device/infinix/Infinix-X6882 fox/device/infinix/

cd fox
source build/envsetup.sh
source device/infinix/Infinix-X6882/vendorsetup.sh
lunch twrp_X6882-eng
mka vendorbootimage -j"$(nproc)"
```

Hasil: `out/target/product/Infinix-X6882/vendor_boot.img`

## Catatan

- Device tree ini memakai modul 5.10.237, sehingga bukan build recovery untuk
  kernel 6.12.
- Untuk target 6.12 nanti, diperlukan set modul X6882 6.12 yang kompatibel atau
  porting modul exact-device ke 6.12.
- Jangan flash `vendor_dlkm` saat mencoba recovery ini.
