import 'dart:io'; // 1. BARU DI SINI: Import untuk menangani file
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart'; // 2. BARU DI SINI: Import untuk akses galeri

class AiStudioScreen extends StatefulWidget {
  const AiStudioScreen({super.key});

  @override
  State<AiStudioScreen> createState() => _AiStudioScreenState();
}

class _AiStudioScreenState extends State<AiStudioScreen> {
  // Controller untuk input
  final TextEditingController _instructionController = TextEditingController();
  final TextEditingController _titleController = TextEditingController();
  
  String selectedCategory = 'Fashion';
  String selectedType = 'Foto';
  String selectedPlatform = 'Instagram';
  DateTime selectedDate = DateTime.now();
  TimeOfDay selectedTime = const TimeOfDay(hour: 12, minute: 0);

  // --- 3. BARU DI SINI: Variabel dan Fungsi Upload ---
  File? _selectedImage; 
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImageFromGallery() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        _selectedImage = File(image.path);
        // Tips: Kita bisa set uploadedImagePath di sini juga jika mau simulasi
      });
    }
  }
  // --------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F6F4),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Row(
          children: [
            const Text("Ai", style: TextStyle(color: Color(0xFF00A86B), fontWeight: FontWeight.bold)),
            const Text("Gency", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
            const Spacer(),
            TextButton(onPressed: () {}, child: const Text("Dashboard", style: TextStyle(color: Colors.black87))),
            TextButton(onPressed: () {}, child: const Text("Schedule", style: TextStyle(color: Colors.black87))),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF42B883),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              ),
              child: const Text("Ai Studio", style: TextStyle(color: Colors.white)),
            ),
            const SizedBox(width: 10),
            const CircleAvatar(radius: 18, backgroundColor: Color(0xFFE0E0E0), child: Icon(Icons.person, color: Colors.white)),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // KOLOM 1: INPUT & UPLOAD
                Expanded(
                  flex: 2,
                  child: _buildCardContainer(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildHeaderSection("AI STUDIO PINTAR", Icons.delete_outline, Icons.refresh),
                        const SizedBox(height: 20),
                        _buildUploadArea(), // Widget ini sudah saya update di bawah
                        const SizedBox(height: 20),
                        const Text("INSTRUKSI DESAIN DAN CAPTION", 
                          style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF00A86B), fontSize: 12)),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            _buildDropdown("Kategori", ["Fashion", "Food", "Tech"], selectedCategory, (val) => setState(() => selectedCategory = val!)),
                            const SizedBox(width: 10),
                            _buildDropdown("Type", ["Foto", "Video", "Ilustrasi"], selectedType, (val) => setState(() => selectedType = val!)),
                          ],
                        ),
                        const SizedBox(height: 12),
                        TextField(
                          controller: _instructionController,
                          maxLines: 4,
                          decoration: InputDecoration(
                            hintText: "Masukkan Instruksi Desain",
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.grey.shade300)),
                            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.grey.shade200)),
                          ),
                        ),
                        const SizedBox(height: 20),
                        _buildActionButton("Generate", const Color(0xFFFF8A00), () {
                          // Simulasi: Ketika generate, foto yang diupload muncul di kolom tengah
                          if(_selectedImage != null) {
                            setState(() {
                              // Kamu bisa memproses foto di sini nanti
                            });
                          }
                        }),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 20),

                // KOLOM 2: HASIL FOTO (OUTPUT)
                Expanded(
                  flex: 2,
                  child: _buildCardContainer(
                    child: Column(
                      children: [
                        _buildHeaderSection("Foto", null, Icons.more_vert),
                        const SizedBox(height: 20),
                        Container(
                          height: 380,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: const Color(0xFFF9F9F9),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.grey.shade200),
                          ),
                          child: _selectedImage == null 
                            ? Center(child: Text("Belum ada hasil. Klik Generate.", style: TextStyle(color: Colors.grey.shade400)))
                            : ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.file(_selectedImage!, fit: BoxFit.cover),
                              ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 20),

                // KOLOM 3: TITLE, CAPTION & SCHEDULING
                Expanded(
                  flex: 2,
                  child: _buildCardContainer(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildHeaderSection("Title & Caption", null, Icons.more_vert),
                        const SizedBox(height: 15),
                        TextField(
                          controller: _titleController,
                          maxLines: 6,
                          decoration: InputDecoration(
                            hintText: "Tulis Judul Postingan...",
                            hintStyle: TextStyle(color: Colors.grey.shade400),
                            border: InputBorder.none,
                          ),
                        ),
                        const Divider(),
                        const Text("Platform", style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF00A86B))),
                        const SizedBox(height: 8),
                        _buildPlatformDropdown(),
                        const SizedBox(height: 15),
                        const Text("JADWAL POSTING", style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF00A86B), fontSize: 12)),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(child: _buildDateTimePicker(Icons.access_time, "${selectedTime.format(context)}", _pickTime)),
                            const SizedBox(width: 10),
                            Expanded(child: _buildDateTimePicker(Icons.calendar_today, "${selectedDate.day}/${selectedDate.month}/${selectedDate.year}", _pickDate)),
                          ],
                        ),
                        const SizedBox(height: 30),
                        _buildActionButton("Posting", const Color(0xFFFF8A00), () {
                           print("Siap Posting ke $selectedPlatform");
                        }),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // --- 4. UPDATE WIDGET UPLOAD AREA ---
  Widget _buildUploadArea() {
    return GestureDetector(
      onTap: _pickImageFromGallery, // Memanggil fungsi buka galeri
      child: Container(
        height: 150,
        width: double.infinity,
        decoration: BoxDecoration(
          color: const Color(0xFFF4FAF7),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFF00A86B), width: 1, style: BorderStyle.solid), 
        ),
        child: _selectedImage == null 
          ? Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.cloud_upload_outlined, color: Color(0xFF00A86B), size: 30),
                const Text("Upload Gambar Di Sini", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                const SizedBox(height: 4),
                Text("Klik Untuk Memilih Dari Galeri", style: TextStyle(color: Colors.grey.shade500, fontSize: 11)),
              ],
            )
          : ClipRRect(
              borderRadius: BorderRadius.circular(11),
              child: Image.file(_selectedImage!, fit: BoxFit.cover),
            ),
      ),
    );
  }

  // Widget helper lainnya tetap sama...
  Widget _buildCardContainer({required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFF00A86B).withOpacity(0.3)),
      ),
      child: child,
    );
  }

  Widget _buildHeaderSection(String title, IconData? leftIcon, IconData? rightIcon) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            if (title == "Foto" || title == "Title & Caption") 
              const CircleAvatar(radius: 12, backgroundColor: Color(0xFFE0E0E0), child: Icon(Icons.person, size: 14, color: Colors.white)),
            const SizedBox(width: 8),
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF00A86B))),
          ],
        ),
        Row(
          children: [
            if (leftIcon != null) Icon(leftIcon, color: Colors.grey.shade400, size: 20),
            if (leftIcon != null) const SizedBox(width: 10),
            if (rightIcon != null) Icon(rightIcon, color: Colors.grey.shade400, size: 20),
          ],
        )
      ],
    );
  }

  Widget _buildDropdown(String label, List<String> items, String currentVal, Function(String?) onChanged) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: const Color(0xFF00A86B),
          borderRadius: BorderRadius.circular(20),
        ),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            value: currentVal,
            dropdownColor: const Color(0xFF00A86B),
            icon: const Icon(Icons.arrow_drop_down, color: Colors.white),
            style: const TextStyle(color: Colors.white, fontSize: 12),
            items: items.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
            onChanged: onChanged,
          ),
        ),
      ),
    );
  }

  Widget _buildPlatformDropdown() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: selectedPlatform,
          isExpanded: true,
          items: ["Instagram", "TikTok", "Facebook"].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
          onChanged: (val) => setState(() => selectedPlatform = val!),
        ),
      ),
    );
  }

  Widget _buildDateTimePicker(IconData icon, String text, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(text, style: const TextStyle(fontSize: 12)),
            Icon(icon, size: 16, color: const Color(0xFF00A86B)),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton(String label, Color color, VoidCallback onPressed) {
    return SizedBox(
      width: double.infinity,
      height: 45,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
          elevation: 0,
        ),
        onPressed: onPressed,
        child: Text(label, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
    );
  }

  Future<void> _pickDate() async {
    DateTime? picked = await showDatePicker(context: context, initialDate: selectedDate, firstDate: DateTime(2024), lastDate: DateTime(2030));
    if (picked != null) setState(() => selectedDate = picked);
  }

  Future<void> _pickTime() async {
    TimeOfDay? picked = await showTimePicker(context: context, initialTime: selectedTime);
    if (picked != null) setState(() => selectedTime = picked);
  }
}