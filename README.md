# GALERI FOTO - KELOMPOK 3

Proyek ini merupakan aplikasi Galeri Foto yang dibuat untuk memenuhi tugas mata kuliah Pemrograman Berorientasi Objek (DTI3019), Program Studi D-4 Teknik Informatika.

## 1. Anggota Kelompok

| No. | Nama | Peran |
|---|---|---|
| 1 | Khanza Atthama Hamzah | Mahasiswa A - Repo & Integrasi |
| 2 | Muhammad Andika Damarjati | Mahasiswa B - Data & Halaman Galeri |
| 3 | Nabilla Risma Ramadhani | Mahasiswa C - Form & Dokumentasi |

## 2. Cara Setup Supabase

1. Buka website [Supabase](https://supabase.com), kemudian login.
2. Pilih **Create a new project**.
3. Lengkapi form pembuatan proyek:
   - Project Name: `pbo-kelompok3-geleri`
   - Database Password: buat password database.
   - Region: biarkan Auto.
4. Gulir ke bawah, kemudian klik **Create new project**.
5. Setelah proyek berhasil dibuat, buka menu **SQL Editor**.
6. Klik **New query**.
7. Salin dan tempel skrip SQL dari file `supabase/setup.sql`.
8. Jalankan skrip SQL tersebut.

Skrip SQL digunakan untuk:
- Membuat tabel `photos`.
- Mengatur kebijakan RLS (Row Level Security).
- Mengaktifkan Realtime.
- Membuat Storage Bucket bernama `photos`.

## 3. Cara Menjalankan Aplikasi dengan env.json

1. Pastikan Flutter dan Dart sudah terpasang.
2. Clone repository GitHub kelompok:

```bash
git clone [https://github.com/nabillarisma10-cmd/pbo_kelompok3.git]
```

3. Masuk ke folder proyek:

```bash
cd pbo_kelompok3
```

4. Salin file `env.example.json` menjadi `env.json`.
5. Buka file `env.json`, kemudian isi dengan konfigurasi dari dashboard Supabase.

Contoh isi `env.json`:

```json
{
  "SUPABASE_URL": "https://mdlypxxnuqecxcuvugrc.supabase.co",
  "SUPABASE_PUBLISHABLE_KEY": "sb_publishable_9wLLkX_9jBYrASlV-A2r0Q_RYMus2bW"
}
```

6. Simpan file `env.json`.
7. Jalankan perintah berikut:

```bash
flutter pub get
flutter run
```

**Catatan:**
- File `env.json` tidak boleh diunggah ke GitHub karena berisi konfigurasi proyek.
- File `env.example.json` digunakan sebagai contoh konfigurasi.
- Gunakan Anon Key, bukan Service Role Key.

## 4. Teknologi yang Digunakan

- Flutter
- Dart
- Supabase
- Git dan GitHub
