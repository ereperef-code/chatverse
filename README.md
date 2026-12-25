# CHATVERSE - Mobile-first Flutter starter

Starter UI Android dengan tema Dark Neon. Saat ini berisi halaman Home, Chat, Game,
Wallet, dan Profil dengan data contoh. Belum ada backend atau fitur online aktif.

## Cara build dari HP menggunakan GitHub Actions

1. Buat repository GitHub bernama `chatverse`.
2. Upload isi folder proyek ini ke repository (termasuk file tersembunyi `.github`).
3. Buka tab **Actions** pada repository dan aktifkan Actions jika diminta.
4. Jalankan workflow **Build CHATVERSE APK** dengan tombol **Run workflow**.
5. Tunggu hingga workflow selesai.
6. Buka hasil workflow dan unduh artifact `chatverse-release-apk`.
7. Ekstrak ZIP artifact untuk mendapatkan `app-release.apk`.

Workflow juga berjalan otomatis setiap kali ada push ke branch `main`.

## Jika mengunggah melalui HP
Pastikan folder `.github/workflows` ikut terunggah. Jika antarmuka GitHub mobile
sulit mengunggah folder tersembunyi, buat file workflow tersebut melalui GitHub
web editor atau gunakan browser dalam mode Desktop.

## Isi starter
- Flutter UI dengan lima tab.
- Tema gelap ungu/biru.
- GitHub Actions workflow untuk membangun APK release di cloud.

## Batasan dan langkah berikutnya
- Chat, login, grup, game, wallet, dan profil saat ini hanya UI/contoh lokal.
- Integrasikan Firebase Authentication, Firestore, Storage, dan Cloud Functions
  sebelum mengaktifkan akun, chat, hadiah, atau transaksi sungguhan.
- Terapkan Firestore Security Rules, moderasi, pelaporan, dan perlindungan privasi.
- APK release dari workflow ini adalah paket uji awal, belum layak dipublikasikan
  sebelum pengujian, konfigurasi signing, kebijakan privasi, dan pemeriksaan keamanan.
