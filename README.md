# WebGIS Kerawanan Banjir Mojokerto

Website: https://webgis-kerawanan-banjir.vercel.app/

Proyek Sistem Informasi Perencanaan Lanjutan, Kelompok 3, Institut Teknologi Sepuluh Nopember. Website menampilkan hasil CNN Mojokerto, tujuh faktor pengkondisi, evaluasi model, dan pengujian raster unggahan.

## Menggunakan arsip GitHub

Unduh dan ekstrak ke satu folder yang sama, pertahankan struktur folder:

1. `website.zip`: website siap jalan pada `flood_webgis/dist/`.
2. `aset-website.zip`: aset sumber untuk membangun ulang website.
3. `sumber-aplikasi.zip`: script website, backend, script pelatihan portabel, dokumentasi, dan template build.
4. `dataset-dan-model-Mojokerto.zip`: data, label, script dan model asli pada `research-original/`.

Untuk hanya melihat website lokal, arsip pertama sudah cukup. Untuk sumber dan penelitian lengkap, ekstrak keempat arsip. `webgis-app.zip` yang lama merupakan paket historis dan tidak dipakai oleh versi final ini.

## Isi repository final

| Folder | Isi |
| --- | --- |
| `flood_webgis/dist/` | Website siap dijalankan, termasuk model browser dan fungsi pencarian Vercel |
| `flood_webgis/` | Sumber antarmuka, animasi, pengolahan raster, dan prediksi browser |
| `flood_webgis/backend/` | Alternatif pemrosesan Python lokal, model Keras, dan empat raster pendukung |
| `research-original/` | Script, tujuh raster, titik sampel, dataset NumPy, model, dan hasil asli dari arsip `model_2.zip` |
| `training/` | Salinan script persiapan dataset, pelatihan, dan pemetaan dengan lokasi folder portabel |
| `outputs/webgis-layout.html` | Template sumber untuk membangun ulang website |
| `docs/` | Daftar dataset, konfigurasi model, dan catatan reproduksi |

## Menjalankan website

Dari folder utama repository, gunakan Python 3:

```sh
python -m http.server 8780 --directory flood_webgis/dist
```

Buka http://127.0.0.1:8780/ atau http://127.0.0.1:8780/#peta. Jangan membuka `index.html` langsung sebagai `file://`; worker prediksi memerlukan HTTP/HTTPS. Basemap dan pencarian tempat memerlukan internet. Endpoint pencarian `api/search.js` dijalankan oleh Vercel; server statis Python tidak menjalankan fungsi tersebut.

Website online menjalankan prediksi melalui Web Worker dan TensorFlow.js WASM. Unggahan dan hasil pengujian browser bersifat sementara dalam sesi pengunjung; hasil Mojokerto tetap menjadi tampilan bawaan. Untuk wilayah lain unggah DEM, NDVI, curah hujan, tutupan lahan, dan jenis tanah. Raster label biner bersifat opsional untuk evaluasi hasil unggahan.

## Membangun ulang website

```sh
python flood_webgis/scripts/build_live.py
```

Hasil ada di `flood_webgis/dist/`. Template `outputs/webgis-layout.html` harus tetap berada pada posisi yang disediakan. Untuk Vercel pilih framework Other, Root Directory `flood_webgis/dist`, dan kosongkan Build Command. `vercel.json` beserta `api/search.js` sudah disertakan. Situs yang sedang online tidak diubah pengaturan hostingnya oleh paket ini.

## Model penelitian

TensorFlow/Keras; input 3 x 3 x 9 pada grid 30 m. Tujuh faktor: elevasi, kemiringan lereng, jarak ke sungai, NDVI, curah hujan, tutupan lahan, dan jenis tanah. Empat konvolusi berurutan menghasilkan 16, 16, 32, dan 32 kanal; setiap konvolusi diikuti Batch Normalization dan ReLU. Flatten menghasilkan 288 nilai, dilanjutkan Dropout 40%, Dense 32 ReLU, Dropout 30%, dan Softmax dua kelas. Total 27.122 parameter.

Ambang 0,348118 dipilih dari F1 validasi. Empat warna peta berasal dari pengelompokan probabilitas dua kelas, bukan pelatihan empat kelas. Metrik test: akurasi 75,25%; F1 0,773; Kappa 0,505; ROC-AUC 0,8185. Rincian dan batas reproduksi tersedia di `docs/MODEL.md`.

## Data dan pelatihan

Data asli disertakan dalam `research-original/outputs/Final Stacks/`. Label Mojokerto berupa titik `titik_sample.shp` dan array `y_train.npy` / `y_test.npy`; paket asli tidak menyediakan raster label Mojokerto.

Gunakan lingkungan Python 3.12 terpisah, lalu:

```sh
python -m pip install -r training/requirements.txt
python training/train_model.py
python training/generate_study_map.py
```

Script pelatihan membaca array dataset tersimpan. Hasil baru masuk `training-results/` sehingga model aktif tidak tertimpa. `prepare_dataset.py` membangun ulang dataset; baca catatan kategori sebelum menjalankannya. Script asli tetap tersedia tanpa modifikasi di `research-original/`. Kesamaan hasil pelatihan ulang dapat dipengaruhi perangkat, versi paket, dan nondeterminisme TensorFlow.

Untuk API Python lokal, pasang `flood_webgis/backend/requirements.txt`, kemudian jalankan:

```sh
python -m uvicorn server:app --app-dir flood_webgis/backend --host 127.0.0.1 --port 8780
```

## Akses dan atribusi

Repository tetap privat sampai pemilik memberi instruksi untuk mengubahnya. Berbagi link repository privat memerlukan akses kolaborator. Kredensial, `.env`, lingkungan Python, serta hasil unggahan pengguna tidak termasuk paket final. Lisensi dari arsip asli dipertahankan di `research-original/LICENSE`; lisensi tersebut tidak otomatis memberi izin atas dataset dan foto tim. Atribusi basemap serta paket pihak ketiga tetap dipertahankan.
