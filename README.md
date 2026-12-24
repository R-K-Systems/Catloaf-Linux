# CatloafLinux 🐱🍞

**CatloafLinux**, Buildroot (Linux çekirdeği + BusyBox + glibc + eudev + Xorg + Openbox + PCManFM) üzerine sıfırdan inşa edilmiş, **USB üzerinden RAM'de çalışan hafif Türkçe kurtarma dağıtımıdır**.

## Özellikler (v0.1)

- **Taban:** Sıfırdan derlenen minimal Buildroot `x86_64` sistemi
- **Açılış:** BIOS + UEFI hibrit GRUB menüsü, doğrudan RAM'e (`initramfs`) yüklenir (açıldıktan sonra USB çıkarılabilir)
- **Masaüstü:** Hafif **Openbox** + **PCManFM** + **xterm** (sağ tık Türkçe kurtarma menüsü ile)
- **Dil / Klavye:** `tr_TR.UTF-8` sistem dili ve `trq` (Türkçe Q) konsol/X11 klavyesi
- **Kurtarma Araçları:** `lsblk`, `fdisk`, `cfdisk`, `parted`, `gdisk`, `e2fsprogs`, `dosfstools`, `ntfs-3g`, `btrfs-progs`, `testdisk` / `photorec`, `ddrescue`, `mc` (Midnight Commander), `htop`, `nano`, `rsync`, `curl`, `wget`, `dhcpcd`
- **Otomatik Derleme:** GitHub Actions ile bulutta otomatik `.iso` üretimi

## Dizin Yapısı

```text
CatloafLınux/
├── .github/workflows/build-iso.yml   # GitHub Actions bulut ISO derleme
├── configs/
│   ├── catloaf_x86_64_defconfig      # Buildroot yapılandırması
│   └── linux-x86_64.fragment         # Linux çekirdek eki (EFI, USB, FS, ağ)
├── board/catloaf/
│   ├── grub/grub.cfg                 # BIOS/UEFI GRUB açılış menüsü
│   ├── rootfs_overlay/               # Türkçe klavye, canlı oturum ve Openbox ayarları
│   ├── post-build.sh                 # Derleme sonrası izin ve dizin ayarları
│   └── make-iso.sh                   # Hibrit ISO üretim betiği
├── Config.in
├── external.desc
└── external.mk
```

## GitHub Actions ile ISO Nasıl Derlenir?

1. GitHub'da yeni bir depo (ör. `CatloafLinux`) oluşturun.
2. Bu klasördeki tüm dosyaları (`.github/` klasörü dahil) depoya yükleyin veya `git push` ile gönderin.
3. GitHub'da **Actions** sekmesine girin.
4. **CatloafLinux ISO Derleme** iş akışının otomatik başlamasını bekleyin (veya **Run workflow** ile manuel başlatın).
5. Derleme tamamlandığında sayfanın altındaki **Artifacts** bölümünden `catloaf-linux-x86_64-iso` dosyasını indirin.

> **Not:** İlk Buildroot derlemesi (araç zinciri + çekirdek + Xorg + Openbox) GitHub Actions üzerinde genellikle 30–60 dakika sürer. İndirme önbelleği sayesinde sonraki derlemeler daha hızlı olur.

## ISO'yu Kullanma / Test Etme

- **USB'ye yazma (Windows):** [Rufus](https://rufus.ie/) (DD modu önerilir) veya [Ventoy](https://www.ventoy.net/) kullanın.
- **Sanal Makine:** VirtualBox / VMware / QEMU üzerinde x86_64, en az **1 GB RAM** vererek başlatın.
- **Giriş:** Grafik masaüstü otomatik açılır. Terminal/CLI modunda `root` kullanıcısı şifresizdir (canlı kurtarma oturumu).
- **Kısayol:** Masaüstünde **sağ tıklayarak** Türkçe kurtarma menüsüne ulaşabilirsiniz.
- **Çekirdek parametresi:** GRUB menüsünden **Yalnızca Terminal / CLI** seçerseniz `catloaf.cli=1` parametresiyle grafik oturum açılmadan doğrudan konsolda başlar.

## Sonraki Adımlar (v0.2 Fikirleri)

- Wi-Fi desteği (`wpa_supplicant` + `linux-firmware` seçili sürücüler)
- Özel duvar kağıdı, simge teması ve CatloafLinux markalaması (`tint2` üst/alt panel)
- Grafik bölümleme ve tarayıcı eklentileri
- GitHub Releases üzerinden otomatik sürüm yayınlama
