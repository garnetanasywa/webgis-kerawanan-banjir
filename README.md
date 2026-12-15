# WebGIS Kerawanan Banjir

Aplikasi penelitian Mojokerto: website, API Python, model CNN dan raster bawaan.
Repositori privat. Jangan mengubah akses menjadi publik tanpa persetujuan pemilik data.

## Deployment Render
- Web Service, runtime Docker, branch main.
- Pilih instance Free. Jangan melakukan upgrade berbayar otomatis.
- Health check: /; port memakai variabel PORT.
- Dockerfile mengekstrak webgis-app.zip sebelum memasang dependensi dan menjalankan server.

webgis-app.zip menyimpan kode dan aset lengkap dengan struktur folder; ini bukan berkas unggahan pengguna.
Model: 7 faktor, 9 kanal, patch 3 x 3. Prediksi memerlukan lima raster masukan.
Kecukupan memori Render Free belum terverifikasi. Hasil pekerjaan bersifat sementara dan dapat hilang saat restart.
