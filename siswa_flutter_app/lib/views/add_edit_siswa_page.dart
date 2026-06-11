import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/siswa_model.dart';
import '../viewmodels/siswa_viewmodel.dart';
import 'theme.dart';

class AddEditSiswaPage extends StatefulWidget {
  final Siswa? siswa;

  const AddEditSiswaPage({super.key, this.siswa});

  @override
  State<AddEditSiswaPage> createState() => _AddEditSiswaPageState();
}

class _AddEditSiswaPageState extends State<AddEditSiswaPage> {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _nisController = TextEditingController();
  final _kelasController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.siswa != null) {
      _namaController.text = widget.siswa!.nama;
      _nisController.text = widget.siswa!.nis;
      _kelasController.text = widget.siswa!.kelas ?? '';
    }
  }

  @override
  void dispose() {
    _namaController.dispose();
    _nisController.dispose();
    _kelasController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.siswa != null;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(isEdit ? 'Edit Siswa' : 'Tambah Siswa Baru'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'INFORMASI PRIBADI',
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: AppTheme.primaryColor,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _namaController,
                decoration: InputDecoration(
                  hintText: 'Nama Lengkap',
                  prefixIcon: const Icon(Icons.person_outline, color: AppTheme.outlineColor),
                  fillColor: Colors.white,
                  filled: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: Color(0xFFE2E8F0)), // Soft border
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                  ),
                ),
                validator: (value) => value == null || value.isEmpty ? 'Nama tidak boleh kosong' : null,
              ),
              
              const SizedBox(height: 32),
              
              Text(
                'INFORMASI AKADEMIK',
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: AppTheme.primaryColor,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _kelasController,
                decoration: InputDecoration(
                  hintText: 'Kelas',
                  prefixIcon: const Icon(Icons.book_outlined, color: AppTheme.outlineColor),
                  fillColor: Colors.white,
                  filled: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _nisController,
                decoration: InputDecoration(
                  hintText: 'Nomor Induk Siswa (NIS)',
                  prefixIcon: const Icon(Icons.badge_outlined, color: AppTheme.outlineColor),
                  fillColor: Colors.white,
                  filled: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                  ),
                ),
                keyboardType: TextInputType.number,
                validator: (value) => value == null || value.isEmpty ? 'NIS tidak boleh kosong' : null,
              ),
              
              const SizedBox(height: 48),
              
              SizedBox(
                width: double.infinity,
                child: Consumer<SiswaViewModel>(
                  builder: (context, viewModel, child) {
                    return viewModel.isLoading
                        ? const Center(child: CircularProgressIndicator())
                        : ElevatedButton(
                            onPressed: () async {
                              if (_formKey.currentState!.validate()) {
                                final newSiswa = Siswa(
                                  nama: _namaController.text,
                                  nis: _nisController.text,
                                  kelas: _kelasController.text,
                                );

                                bool success;
                                if (isEdit) {
                                  success = await viewModel.updateSiswa(widget.siswa!.id!, newSiswa);
                                } else {
                                  success = await viewModel.addSiswa(newSiswa);
                                }

                                if (mounted) {
                                  if (success) {
                                    Navigator.pop(context);
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(content: Text(isEdit ? 'Data diupdate!' : 'Siswa ditambah!')),
                                    );
                                  } else {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(content: Text(viewModel.errorMessage)),
                                    );
                                  }
                                }
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppTheme.primaryColor,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: Text(
                              isEdit ? 'Update Data' : 'Daftarkan Siswa',
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                            ),
                          );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
