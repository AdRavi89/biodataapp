import 'package:flutter/material.dart';
import '../models/friend.dart';

class AddEditScreen extends StatefulWidget {
  final Friend? friend;

  const AddEditScreen({Key? key, this.friend}) : super(key: key);

  @override
  State<AddEditScreen> createState() => _AddEditScreenState();
}

class _AddEditScreenState extends State<AddEditScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _nameController;
  late TextEditingController _nimController;
  late TextEditingController _majorController;
  late TextEditingController _addressController;
  late TextEditingController _phoneController;
  late TextEditingController _photoUrlController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.friend?.name ?? '');
    _nimController = TextEditingController(text: widget.friend?.nim ?? '');
    _majorController = TextEditingController(text: widget.friend?.major ?? '');
    _addressController = TextEditingController(
      text: widget.friend?.address ?? '',
    );
    _phoneController = TextEditingController(text: widget.friend?.phone ?? '');
    _photoUrlController = TextEditingController(
      text: widget.friend?.photoUrl ?? '',
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _nimController.dispose();
    _majorController.dispose();
    _addressController.dispose();
    _phoneController.dispose();
    _photoUrlController.dispose();
    super.dispose();
  }

  void _saveData() {
    if (_formKey.currentState!.validate()) {
      final friend = Friend(
        id: widget.friend?.id ?? DateTime.now().toString(),
        name: _nameController.text,
        nim: _nimController.text,
        major: _majorController.text,
        address: _addressController.text,
        phone: _phoneController.text,
        photoUrl: _photoUrlController.text,
      );

      Navigator.pop(context, friend);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.friend == null ? 'Tambah Biodata' : 'Edit Biodata'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: 'Nama'),
                validator: (value) =>
                    value!.isEmpty ? 'Nama tidak boleh kosong' : null,
              ),
              TextFormField(
                controller: _nimController,
                decoration: const InputDecoration(labelText: 'NIM'),
                validator: (value) =>
                    value!.isEmpty ? 'NIM tidak boleh kosong' : null,
              ),
              TextFormField(
                controller: _majorController,
                decoration: const InputDecoration(labelText: 'Jurusan'),
              ),
              TextFormField(
                controller: _addressController,
                decoration: const InputDecoration(labelText: 'Alamat'),
              ),
              TextFormField(
                controller: _phoneController,
                decoration: const InputDecoration(labelText: 'No. Telepon'),
                keyboardType: TextInputType.phone,
              ),
              TextFormField(
                controller: _photoUrlController,
                decoration: const InputDecoration(
                  labelText: 'URL Foto (opsional)',
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _saveData,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
                child: const Text('Simpan', style: TextStyle(fontSize: 16)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
