import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
// Import provider studio kamu di sini (asumsi namanya StudioProvider)
// import '../providers/studio_provider.dart'; 

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final user = authProvider.user;
    
    // Data dummy jika provider belum siap, nanti ganti dengan context.watch<StudioProvider>()
    int totalKonten = 0; 
    int draftAktif = 0;
    int dipostingCount = 0;

    return Scaffold(
      backgroundColor: const Color(0xFFF1F6F4), // Warna dasar sesuai desain web
      appBar: _buildModernAppBar(context, authProvider),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 1. Header: Ringkasan Aktivitas
            _buildHeaderSection(user?.username ?? "Kreator"),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
              child: Column(
                children: [
                  // 2. Baris Kartu Statistik (Total, Draft, Posting, Platform)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildStatCard("Total Konten", totalKonten.toString(), "5+", true),
                      _buildStatCard("Draft Aktif", draftAktif.toString(), "6+", false),
                      _buildStatCard("Diposting", dipostingCount.toString(), "2+", false),
                      _buildPlatformDistCard(),
                    ],
                  ),
                  const SizedBox(height: 30),

                  // 3. Tren Produksi Konten (Grafik Placeholder)
                  _buildTrendSection(),
                  const SizedBox(height: 30),

                  // 4. Riwayat Konten (Nyambung dengan data input)
                  _buildHistorySection(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // APP BAR HD
  PreferredSizeWidget _buildModernAppBar(BuildContext context, AuthProvider auth) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      title: Row(
        children: [
          Text("Ai", style: GoogleFonts.plusJakartaSans(color: const Color(0xFF00A86B), fontWeight: FontWeight.bold)),
          Text("Gency", style: GoogleFonts.plusJakartaSans(color: Colors.black, fontWeight: FontWeight.bold)),
          const Spacer(),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF42B883),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            ),
            child: const Text("Dashboard", style: TextStyle(color: Colors.white)),
          ),
          const SizedBox(width: 10),
          TextButton(onPressed: () => Navigator.pushNamed(context, '/schedule'), child: const Text("Schedule", style: TextStyle(color: Colors.black87))),
          const SizedBox(width: 10),
          TextButton(onPressed: () => Navigator.pushNamed(context, '/ai-studio'), child: const Text("Ai Studio", style: TextStyle(color: Colors.black87))),
          const SizedBox(width: 10),
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.redAccent, size: 20),
            onPressed: () => auth.logout(),
          ),
        ],
      ),
    );
  }

  // HEADER SECTION
  Widget _buildHeaderSection(String name) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 40),
      child: Row(
        children: [
          const Icon(Icons.laptop_mac, size: 50, color: Color(0xFF333333)),
          const SizedBox(width: 20),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Ringkasan Aktivitas", style: GoogleFonts.plusJakartaSans(fontSize: 28, fontWeight: FontWeight.bold)),
              Row(
                children: [
                  const Text("Pusat komando Anda untuk memantau performa konten."),
                  const SizedBox(width: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(color: const Color(0xFFDFF6DD), borderRadius: BorderRadius.circular(10)),
                    child: const Text("● Indikator Aktif", style: TextStyle(color: Color(0xFF00A86B), fontSize: 10, fontWeight: FontWeight.bold)),
                  )
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  // STATISTIC CARD (HD & Clean)
  Widget _buildStatCard(String title, String value, String growth, bool isPrimary) {
    return Expanded(
      child: Container(
        height: 180,
        margin: const EdgeInsets.only(right: 20),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isPrimary ? const Color(0xFF42B883) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10)],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(title, style: TextStyle(color: isPrimary ? Colors.white : Colors.black87, fontWeight: FontWeight.w600)),
                Icon(Icons.arrow_outward, color: isPrimary ? Colors.white70 : Colors.black26, size: 18),
              ],
            ),
            const Spacer(),
            Text(value, style: GoogleFonts.plusJakartaSans(fontSize: 48, fontWeight: FontWeight.bold, color: isPrimary ? Colors.white : Colors.black)),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(color: isPrimary ? Colors.white24 : const Color(0xFFF1F6F4), borderRadius: BorderRadius.circular(8)),
              child: Text("$growth Increased from last month", style: TextStyle(color: isPrimary ? Colors.white : Colors.green, fontSize: 10)),
            )
          ],
        ),
      ),
    );
  }

  // PLATFORM DISTRIBUTION CARD
  Widget _buildPlatformDistCard() {
    return Container(
      width: 250,
      height: 180,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Distribusi Platform", style: TextStyle(fontWeight: FontWeight.bold)),
          const Spacer(),
          Center(
            child: Column(
              children: [
                Text("0", style: GoogleFonts.plusJakartaSans(fontSize: 32, fontWeight: FontWeight.bold)),
                const Text("TOTAL", style: TextStyle(fontSize: 10, color: Colors.grey)),
              ],
            ),
          ),
          const Spacer(),
        ],
      ),
    );
  }

  // TREND SECTION
  Widget _buildTrendSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Tren Produksi Konten", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          const Text("Distribusi status konten selama bulan ini.", style: TextStyle(color: Colors.grey, fontSize: 13)),
          const SizedBox(height: 40),
          // Garis-garis tipis ala chart di screenshot
          for (int i = 0; i < 5; i++)
            Container(
              margin: const EdgeInsets.only(bottom: 25),
              height: 1,
              color: Colors.grey.withOpacity(0.1),
            ),
          Center(child: Text("Belum ada data produksi", style: TextStyle(color: Colors.grey.shade400))),
        ],
      ),
    );
  }

  // HISTORY SECTION
  Widget _buildHistorySection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
      child: Column(
        children: [
          Row(
            children: [
              const Text("Riwayat Konten", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              const Spacer(),
              const Text("0 item", style: TextStyle(color: Colors.grey)),
            ],
          ),
          const SizedBox(height: 50),
          const Icon(Icons.search, size: 40, color: Color(0xFFF1F6F4)),
          const SizedBox(height: 10),
          const Text("Tidak ada hasil", style: TextStyle(fontWeight: FontWeight.bold)),
          const Text("Konten yang sudah diposting atau draft akan muncul di sini.", style: TextStyle(color: Colors.grey, fontSize: 12)),
          const SizedBox(height: 50),
        ],
      ),
    );
  }
}