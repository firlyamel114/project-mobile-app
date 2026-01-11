import 'package:flutter/material.dart';
import 'register_mahasiswa_view.dart';
import 'register_admin_view.dart';

class RegisterSelectionView extends StatelessWidget {
  const RegisterSelectionView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pilih Jenis Pendaftaran"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Daftar Sebagai Apa?",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              "Silakan pilih peran anda untuk melanjutkan pendaftaran",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 40),
            
            // Pilihan Mahasiswa
            _buildSelectionCard(
              context,
              title: "Mahasiswa",
              subtitle: "Untuk kamu yang ingin bergabung dengan UKM",
              icon: Icons.school,
              color: Colors.blue,
              destination: const RegisterMahasiswaView(),
            ),
            
            const SizedBox(height: 20),
            
            // Pilihan Koordinator UKM
            _buildSelectionCard(
              context,
              title: "Koordinator UKM",
              subtitle: "Untuk pengurus yang ingin mendaftarkan organisasinya",
              icon: Icons.admin_panel_settings,
              color: Colors.indigo,
              destination: const RegisterAdminView(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSelectionCard(BuildContext context, 
      {required String title, required String subtitle, required IconData icon, required Color color, required Widget destination}) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: InkWell(
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => destination)),
        borderRadius: BorderRadius.circular(15),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Row(
            children: [
              CircleAvatar(
                radius: 30,
                backgroundColor: color.withOpacity(0.1),
                child: Icon(icon, size: 30, color: color),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    Text(subtitle, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }
}