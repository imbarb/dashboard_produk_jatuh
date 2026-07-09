# Panduan Penggunaan Dashboard Produk Jatuh

## Fitur CRUD (Create, Read, Update, Delete)

### 1. **CREATE - Menambah Data Baru**

1. Buka dashboard di browser: `http://localhost:3000`
2. Pada bagian **"Input Data Produk Jatuh"** (bagian atas), isi form:
   - **Tanggal**: Pilih tanggal kejadian (default: hari ini)
   - **Shift**: Pilih PAGI atau MALAM
   - **Mesin**: Pilih SPIRAL 1, SPIRAL 2, ISHIDA, atau AUTONIC
   - **Produk**: Ketik nama produk (misal: CHIKUWA, BAKSO IKAN, dll)
   - **Berat (KG)**: Masukkan berat dalam kilogram (misal: 5.50)
3. Klik tombol **"Simpan Data"**
4. Data akan otomatis tersimpan ke database dan dashboard akan ter-refresh

### 2. **READ - Melihat Data**

Data ditampilkan dalam beberapa cara:
- **KPI Cards**: Ringkasan statistik (Total KG, Mesin Bermasalah, dll)
- **Grafik Tren**: Line chart pergerakan harian per mesin
- **Pie Chart**: Distribusi per mesin
- **Bar Chart**: Top 5 produk dengan waste tertinggi
- **Tabel Rincian**: Daftar lengkap semua log data

**Filter Data:**
- Gunakan dropdown **Tanggal**, **Shift**, **Mesin**, dan **Produk**
- Dashboard akan otomatis ter-update sesuai filter yang dipilih

### 3. **UPDATE - Mengedit Data**

1. Di tabel "Rincian Log Produk Jatuh", cari data yang ingin diedit
2. Klik icon **pensil (Edit)** di kolom "Aksi"
3. Form input akan terisi otomatis dengan data tersebut
4. Ubah data yang diinginkan
5. Klik **"Update Data"**
6. Data akan terupdate di database dan dashboard ter-refresh

### 4. **DELETE - Menghapus Data**

1. Di tabel "Rincian Log Produk Jatuh", cari data yang ingin dihapus
2. Klik icon **tempat sampah (Hapus)** di kolom "Aksi"
3. Konfirmasi penghapusan
4. Data akan terhapus dari database dan dashboard ter-refresh

## Tips Penggunaan

### Menyembunyikan Form Input
- Klik tombol **"Sembunyikan"** di pojok kanan form untuk menyembunyikan form
- Klik **"Tampilkan"** untuk menampilkan kembali

### Reset Form
- Klik tombol **"Reset"** untuk mengosongkan semua field
- Berguna saat ingin membatalkan edit atau input baru

### Validasi Input
- Semua field bertanda **bintang merah (*)** wajib diisi
- Berat (KG) harus berupa angka positif
- Shift hanya bisa PAGI atau MALAM
- Mesin hanya bisa SPIRAL 1, SPIRAL 2, ISHIDA, atau AUTONIC

## Troubleshooting

### Data tidak tersimpan?
- Pastikan backend server berjalan (`npm run dev`)
- Pastikan database PostgreSQL aktif
- Cek console browser (F12) untuk error
- Verifikasi koneksi database di file `.env`

### Dashboard tidak ter-refresh?
- Tekan F5 untuk refresh manual
- Cek status koneksi di pojok kanan atas (harus hijau)

### Error "password authentication failed"?
- Periksa file `backend/.env`
- Pastikan `DB_PASSWORD` sesuai dengan password PostgreSQL Anda
- Pastikan `DB_PORT=5432` (bukan 3000)

## API Endpoints (untuk Developer)

```
POST   /api/waste          - Tambah data baru
GET    /api/waste          - Ambil semua data (dengan filter)
PUT    /api/waste/:id      - Update data
DELETE /api/waste/:id      - Hapus data
GET    /api/waste/kpi      - Ambil ringkasan KPI
GET    /api/waste/filters  - Ambil data untuk filter
```

## Kontak Support

Jika ada pertanyaan atau masalah, hubungi tim IT.
