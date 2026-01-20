import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/matakuliah_controller.dart';
import '../models/matakuliah.dart';

class MatakuliahView extends StatelessWidget {
  final MatakuliahController controller = Get.put(MatakuliahController());

  MatakuliahView({super.key});

  void _showForm(BuildContext context, {Matakuliah? matakuliah}) {
    final isEdit = matakuliah != null;
    final kdMtkController = TextEditingController(text: isEdit ? matakuliah!.kdMtk : '');
    final namaMtkController = TextEditingController(text: isEdit ? matakuliah.namaMtk : '');
    final sksController = TextEditingController(text: isEdit ? matakuliah.sks : '');
    final semesterController = TextEditingController(text: isEdit ? matakuliah.semester : '');
    final kategoriController = TextEditingController(text: isEdit ? matakuliah.kategori : '');

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(isEdit ? 'Edit Matakuliah' : 'Tambah Matakuliah'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(controller: kdMtkController, decoration: const InputDecoration(labelText: 'Kode MTK')),
                TextField(controller: namaMtkController, decoration: const InputDecoration(labelText: 'Nama MTK')),
                TextField(controller: sksController, decoration: const InputDecoration(labelText: 'SKS')),
                TextField(controller: semesterController, decoration: const InputDecoration(labelText: 'Semester')),
                TextField(controller: kategoriController, decoration: const InputDecoration(labelText: 'Kategori')),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () {
                final newMatakuliah = Matakuliah(
                  id: isEdit ? matakuliah.id : null,
                  kdMtk: kdMtkController.text,
                  namaMtk: namaMtkController.text,
                  sks: sksController.text,
                  semester: semesterController.text,
                  kategori: kategoriController.text,
                );
                if (isEdit) {
                  controller.updateMatakuliah(matakuliah.id!, newMatakuliah);
                } else {
                  controller.addMatakuliah(newMatakuliah);
                }
                Navigator.pop(context);
              },
              child: Text(isEdit ? 'Update' : 'Simpan'),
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
        title: const Text('Data Matakuliah'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => _showForm(context),
          ),
        ],
      ),
      body: Obx(() {
        if (controller.matakuliahList.isEmpty) {
          return const Center(child: Text('Tidak ada data matakuliah'));
        }
        return ListView.builder(
          itemCount: controller.matakuliahList.length,
          itemBuilder: (context, index) {
            final matakuliah = controller.matakuliahList[index];
            return Card(
              margin: const EdgeInsets.all(8),
              child: ListTile(
                title: Text(matakuliah.namaMtk),
                subtitle: Text('Kode: ${matakuliah.kdMtk} | SKS: ${matakuliah.sks} | Semester: ${matakuliah.semester}'),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit, color: Colors.blue),
                      onPressed: () => _showForm(context, matakuliah: matakuliah),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => controller.deleteMatakuliah(matakuliah.id!),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}