import 'package:flutter/material.dart';
import 'kendaraan_model.dart'; // Pastikan file model ada di folder yang sama

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Manajemen Data Kendaraan',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 0, 62, 233),
        ),
        useMaterial3: true,
      ),
      home: const ManajemenKendaraan(),
    );
  }
}

// HALAMAN UTAMA
class ManajemenKendaraan extends StatefulWidget {
  const ManajemenKendaraan({super.key});

  @override
  State<ManajemenKendaraan> createState() => _ManajemenKendaraanState();
}

class _ManajemenKendaraanState extends State<ManajemenKendaraan> {
  // List untuk menyimpan data kendaraan
  final List<Kendaraan> _daftarKendaraan = [];

  // Fungsi Form untuk TAMBAH dan UBAH
  // Jika index == null  -> mode tambah
  // Jika index != null  -> mode ubah (form terisi data lama)
  void _tampilkanForm({int? index}) {
    final bool modeUbah = index != null;
    final Kendaraan? dataLama = modeUbah ? _daftarKendaraan[index] : null;

    final formKey = GlobalKey<FormState>();
    final nomorPolisiController =
        TextEditingController(text: dataLama?.nomorPolisi ?? '');
    final namaKendaraanController =
        TextEditingController(text: dataLama?.namaKendaraan ?? '');
    final merekController = TextEditingController(text: dataLama?.merek ?? '');
    final tahunController =
        TextEditingController(text: dataLama?.tahun.toString() ?? '');
    final warnaController = TextEditingController(text: dataLama?.warna ?? '');

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(modeUbah ? 'Ubah Data Kendaraan' : 'Tambah Data Kendaraan'),
          content: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: nomorPolisiController,
                    decoration: const InputDecoration(labelText: 'Nomor Polisi'),
                    validator: (value) =>
                        value == null || value.isEmpty ? 'Wajib diisi' : null,
                  ),
                  TextFormField(
                    controller: namaKendaraanController,
                    decoration:
                        const InputDecoration(labelText: 'Nama Kendaraan'),
                    validator: (value) =>
                        value == null || value.isEmpty ? 'Wajib diisi' : null,
                  ),
                  TextFormField(
                    controller: merekController,
                    decoration: const InputDecoration(labelText: 'Merek'),
                    validator: (value) =>
                        value == null || value.isEmpty ? 'Wajib diisi' : null,
                  ),
                  TextFormField(
                    controller: tahunController,
                    decoration: const InputDecoration(labelText: 'Tahun'),
                    keyboardType: TextInputType.number,
                    validator: (value) =>
                        value == null || value.isEmpty ? 'Wajib diisi' : null,
                  ),
                  TextFormField(
                    controller: warnaController,
                    decoration: const InputDecoration(labelText: 'Warna'),
                    validator: (value) =>
                        value == null || value.isEmpty ? 'Wajib diisi' : null,
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  final kendaraanBaru = Kendaraan(
                    nomorPolisi: nomorPolisiController.text,
                    namaKendaraan: namaKendaraanController.text,
                    merek: merekController.text,
                    tahun: tahunController.text,
                    warna: warnaController.text,
                  );

                  setState(() {
                    if (modeUbah) {
                      // Ganti data lama dengan data baru
                      _daftarKendaraan[index] = kendaraanBaru;
                    } else {
                      // Tambahkan data baru
                      _daftarKendaraan.add(kendaraanBaru);
                    }
                  });

                  Navigator.pop(context);

                  ScaffoldMessenger.of(this.context).showSnackBar(
                    SnackBar(
                      content: Text(modeUbah
                          ? 'Data berhasil diubah'
                          : 'Data berhasil ditambahkan'),
                    ),
                  );
                }
              },
              child: Text(modeUbah ? 'Update' : 'Simpan'),
            ),
          ],
        );
      },
    );
  }

  // Fungsi konfirmasi HAPUS data
  void _konfirmasiHapus(int index) {
    final kendaraan = _daftarKendaraan[index];

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Hapus Data'),
          content: Text(
            'Yakin ingin menghapus "${kendaraan.namaKendaraan} (${kendaraan.nomorPolisi})"?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                setState(() {
                  _daftarKendaraan.removeAt(index);
                });
                Navigator.pop(context);

                ScaffoldMessenger.of(this.context).showSnackBar(
                  const SnackBar(content: Text('Data berhasil dihapus')),
                );
              },
              child: const Text('Hapus'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Manajemen Data Kendaraan'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: _daftarKendaraan.isEmpty
          ? const Center(
              child: Text(
                'Tidak ada data kendaraan',
                style: TextStyle(fontSize: 16),
              ),
            )
          : ListView.builder(
              itemCount: _daftarKendaraan.length,
              itemBuilder: (context, index) {
                final kendaraan = _daftarKendaraan[index];
                return Card(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: ListTile(
                    leading: const Icon(Icons.directions_car, size: 40),
                    title: Text(
                      '${kendaraan.namaKendaraan} (${kendaraan.nomorPolisi})',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      'Merek: ${kendaraan.merek}\nTahun: ${kendaraan.tahun} | Warna: ${kendaraan.warna}',
                    ),
                    isThreeLine: true,
                    // Tombol Ubah & Hapus di sisi kanan
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.blue),
                          tooltip: 'Ubah',
                          onPressed: () => _tampilkanForm(index: index),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          tooltip: 'Hapus',
                          onPressed: () => _konfirmasiHapus(index),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _tampilkanForm(), // Mode tambah
        icon: const Icon(Icons.add),
        label: const Text('Tambah Data'),
      ),
    );
  }
}