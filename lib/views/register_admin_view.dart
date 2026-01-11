import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../services/auth_service.dart';
import 'package:flutter/foundation.dart'; // Penting untuk kIsWeb

class RegisterAdminView extends StatefulWidget {
  const RegisterAdminView({super.key});

  @override
  State<RegisterAdminView> createState() => _RegisterAdminViewState();
}

class _RegisterAdminViewState extends State<RegisterAdminView> {
  final _usernameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _namaUkmController = TextEditingController();
  final _deskripsiController = TextEditingController();

  XFile? _pickedFile; // Gunakan XFile agar support Web
  final _authService = AuthService();
  bool _isLoading = false;

  Future<void> _pickImage() async {
    final pickedFile = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() => _pickedFile = pickedFile);
    }
  }

  void _handleRegisterAdmin() async {
    if (_pickedFile == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Harap pilih Logo UKM")),
      );
      return;
    }

    setState(() => _isLoading = true);

    // Kirim _pickedFile (XFile) ke service, bukan sekadar path String
    final response = await _authService.registerAdminUkm(
      username: _usernameController.text,
      email: _emailController.text,
      password: _passwordController.text,
      namaUkm: _namaUkmController.text,
      deskripsi: _deskripsiController.text,
      xFile: _pickedFile!, // Pastikan AuthService sudah menerima parameter XFile
    );

    setState(() => _isLoading = false);

    if (response['status'] == true) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text("Berhasil!"),
          content: Text(response['message'] ?? "Registrasi berhasil, menunggu verifikasi."),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("OK"),
            ),
          ],
        ),
      ).then((_) => Navigator.pop(context));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Gagal: ${response['message']}")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Daftar Admin UKM")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            GestureDetector(
              onTap: _pickImage,
              child: CircleAvatar(
                radius: 50,
                backgroundColor: Colors.grey[300],
                // Menggunakan child ClipOval karena backgroundImage: FileImage error di Web
                child: ClipOval(
                  child: _pickedFile != null
                      ? (kIsWeb
                          ? Image.network(_pickedFile!.path, width: 100, height: 100, fit: BoxFit.cover)
                          : Image.file(File(_pickedFile!.path), width: 100, height: 100, fit: BoxFit.cover))
                      : const Icon(Icons.add_a_photo, size: 30),
                ),
              ),
            ),
            const SizedBox(height: 8),
            const Text("Klik untuk pilih Logo UKM", style: TextStyle(fontSize: 12)),
            const SizedBox(height: 20),
            TextField(
              controller: _usernameController,
              decoration: const InputDecoration(labelText: "Nama Admin", border: OutlineInputBorder()),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _namaUkmController,
              decoration: const InputDecoration(labelText: "Nama UKM", border: OutlineInputBorder()),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _emailController,
              decoration: const InputDecoration(labelText: "Email", border: OutlineInputBorder()),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _passwordController,
              obscureText: true,
              decoration: const InputDecoration(labelText: "Password", border: OutlineInputBorder()),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _deskripsiController,
              maxLines: 3,
              decoration: const InputDecoration(labelText: "Deskripsi UKM", border: OutlineInputBorder()),
            ),
            const SizedBox(height: 30),
            _isLoading
                ? const CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: _handleRegisterAdmin,
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 50),
                      backgroundColor: Colors.indigo,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text("DAFTAR SEBAGAI ADMIN UKM"),
                  ),
          ],
        ),
      ),
    );
  }
}