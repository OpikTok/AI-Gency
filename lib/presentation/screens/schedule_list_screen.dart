import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart'; // Pastikan sudah ada di pubspec.yaml

class ScheduleListScreen extends StatefulWidget {
  const ScheduleListScreen({super.key});

  @override
  State<ScheduleListScreen> createState() => _ScheduleListScreenState();
}

class _ScheduleListScreenState extends State<ScheduleListScreen> {
  String selectedPlatform = "Semua";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F6F4), // Background soft green sesuai desain
      appBar: _buildModernAppBar(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header Section dengan Search Bar Besar
            _buildHeaderSection(),
            
            // List Content Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
              child: Column(
                children: [
                  // Jika data kosong, tampilkan placeholder sesuai gambar
                  _buildEmptyState(),
                  
                  // Contoh jika nanti ada data (Riwayat dari AI Studio)
                  // _buildDraftItem("Fashion Trendy", "Instagram", "assets/images/shoes.png"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 1. APP BAR MODERN (Sesuai Dashboard)
  PreferredSizeWidget _buildModernAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      title: Row(
        children: [
          Text("Ai", style: GoogleFonts.plusJakartaSans(color: const Color(0xFF00A86B), fontWeight: FontWeight.bold)),
          Text("Gency", style: GoogleFonts.plusJakartaSans(color: Colors.black, fontWeight: FontWeight.bold)),
          const Spacer(),
          TextButton(onPressed: () {}, child: const Text("Dashboard", style: TextStyle(color: Colors.black87))),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF42B883),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            ),
            child: const Text("Schedule", style: TextStyle(color: Colors.white)),
          ),
          const SizedBox(width: 10),
          TextButton(onPressed: () {}, child: const Text("Ai Studio", style: TextStyle(color: Colors.black87))),
          const SizedBox(width: 10),
          const CircleAvatar(radius: 18, backgroundColor: Color(0xFFE0E0E0), child: Icon(Icons.person, color: Colors.white)),
        ],
      ),
    );
  }

  // 2. HEADER: DAFTAR DRAFT & SEARCH
  Widget _buildHeaderSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 40),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.description_outlined, size: 40, color: Color(0xFF00A86B)),
              const SizedBox(width: 15),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Daftar Draft", style: GoogleFonts.plusJakartaSans(fontSize: 28, fontWeight: FontWeight.bold, color: const Color(0xFF333333))),
                  const Text("Ruang kerjamu untuk mengelola, mengedit, dan menyempurnakan postingan.", style: TextStyle(color: Colors.grey)),
                ],
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(color: const Color(0xFFDFF6DD), borderRadius: BorderRadius.circular(20)),
                child: const Text("● 0 Tersimpan", style: TextStyle(color: Color(0xFF00A86B), fontWeight: FontWeight.bold, fontSize: 12)),
              )
            ],
          ),
          const SizedBox(height: 30),
          
          // Search & Filter Row
          Row(
            children: [
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
                  ),
                  child: const TextField(
                    decoration: InputDecoration(
                      hintText: "Cari konten draft...",
                      prefixIcon: Icon(Icons.search, color: Colors.grey),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(vertical: 15),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 20),
              _buildPlatformFilter(),
            ],
          ),
        ],
      ),
    );
  }

  // 3. FILTER PLATFORM (Icon Instagram, FB, dll)
  Widget _buildPlatformFilter() {
    return Container(
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(30)),
      child: Row(
        children: [
          _filterItem("Semua", true),
          _filterIcon(Icons.camera_alt, Colors.pink), // Instagram
          _filterIcon(Icons.facebook, Colors.blue),
          _filterIcon(Icons.send, Colors.lightBlue), // Telegram
        ],
      ),
    );
  }

  Widget _filterItem(String label, bool active) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      decoration: BoxDecoration(color: active ? const Color(0xFF00A86B) : Colors.transparent, borderRadius: BorderRadius.circular(20)),
      child: Text(label, style: TextStyle(color: active ? Colors.white : Colors.black, fontWeight: FontWeight.bold)),
    );
  }

  Widget _filterIcon(IconData icon, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Icon(icon, color: color, size: 20),
    );
  }

  // 4. EMPTY STATE (Tampilan jika belum ada riwayat dari AI Studio)
  Widget _buildEmptyState() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const SizedBox(height: 50),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 20)]),
          child: const Icon(Icons.search, size: 50, color: Colors.grey),
        ),
        const SizedBox(height: 20),
        Text("Belum ada draft.", style: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.bold, fontSize: 18)),
        const Text("Draft yang kamu buat di Ai Studio akan muncul di sini.", style: TextStyle(color: Colors.grey)),
      ],
    );
  }
}