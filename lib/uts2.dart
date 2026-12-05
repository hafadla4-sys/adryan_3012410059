import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'LMS Kampus',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Sans',
        colorSchemeSeed: const Color(0xFF6B3FA0),
      ),
      home: const LmsKampusScreen(),
    );
  }
}

class LmsKampusScreen extends StatefulWidget {
  const LmsKampusScreen({super.key});

  @override
  State<LmsKampusScreen> createState() => _LmsKampusScreenState();
}

class _LmsKampusScreenState extends State<LmsKampusScreen> {
  // 0: Error Server (Tab Jelajah)
  // 1: Menghubungkan Kembali (Tab Jelajah)
  // 2: Tersimpan 2 Kelas (Tab Tersimpan)
  // 3: Tersimpan 1 Kelas (Tab Tersimpan)
  // 4: Belum Ada Kelas Tersimpan (Tab Tersimpan)
  int _screenState = 2;

  @override
  Widget build(BuildContext context) {
    final bool isTersimpanTab = _screenState >= 2;
    final int savedCount = _screenState == 2 ? 2 : (_screenState == 3 ? 1 : 0);

    return Scaffold(
      backgroundColor: const Color(0xFFF6F5FA),
      body: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: _buildBodyContent(),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomNav(isTersimpanTab, savedCount),
    );
  }

  // ==================== HEADER UNGU ====================
  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.only(top: 48, left: 20, right: 20, bottom: 24),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF5D359C), Color(0xFF7B4EC2)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(28),
          bottomRight: Radius.circular(28),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.school_rounded,
                  color: Color(0xFF6B3FA0),
                  size: 26,
                ),
              ),
              const SizedBox(width: 12),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'LMS Kampus',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Future of Learning',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ],
          ),
          // Tombol ganti tampilan (untuk demo 5 layar sesuai soal)
          PopupMenuButton<int>(
            tooltip: 'Pilih Tampilan Layar',
            icon: const Icon(Icons.layers_rounded, color: Colors.white),
            onSelected: (value) {
              setState(() {
                _screenState = value;
              });
            },
            itemBuilder: (context) => const [
              PopupMenuItem(value: 0, child: Text('1. Gagal Memuat Server')),
              PopupMenuItem(value: 1, child: Text('2. Menghubungkan Kembali')),
              PopupMenuItem(value: 2, child: Text('3. Tersimpan (2 Kelas)')),
              PopupMenuItem(value: 3, child: Text('4. Tersimpan (1 Kelas)')),
              PopupMenuItem(value: 4, child: Text('5. Tersimpan (Kosong)')),
            ],
          ),
        ],
      ),
    );
  }

  // ==================== KONTEN UTAMA ====================
  Widget _buildBodyContent() {
    switch (_screenState) {
      case 0:
        return _buildErrorServerView();
      case 1:
        return _buildReconnectingView();
      case 2:
        return _buildSavedListView(count: 2);
      case 3:
        return _buildSavedListView(count: 1);
      case 4:
      default:
        return _buildEmptySavedView();
    }
  }

  // TAMPILAN 1: Tidak dapat memuat kelas dari server
  Widget _buildErrorServerView() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: const Color(0xFFEDE7F6),
                  shape: BoxShape.circle,
                ),
              ),
              const Icon(
                Icons.cloud_off_rounded,
                size: 64,
                color: Color(0xFF7B4EC2),
              ),
              Positioned(
                right: 16,
                bottom: 16,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: Colors.redAccent,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.close, color: Colors.white, size: 18),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          const Text(
            'Tidak dapat memuat\nkelas dari server',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2D2342),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Periksa koneksi internetmu\ndan coba lagi.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13, color: Colors.black54),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            height: 46,
            child: ElevatedButton.icon(
              onPressed: () => setState(() => _screenState = 1),
              icon: const Icon(Icons.refresh_rounded, color: Colors.white),
              label: const Text(
                'Coba Lagi',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF6B3FA0),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Kelas tersimpan tetap dapat dibuka',
            style: TextStyle(fontSize: 11, color: Colors.black45),
          ),
        ],
      ),
    );
  }

  // TAMPILAN 2: Menghubungkan kembali...
  Widget _buildReconnectingView() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: const Color(0xFFEDE7F6),
              borderRadius: BorderRadius.circular(24),
            ),
            child: const Icon(
              Icons.laptop_chromebook_rounded,
              size: 64,
              color: Color(0xFF6B3FA0),
            ),
          ),
          const SizedBox(height: 28),
          const SizedBox(
            width: 32,
            height: 32,
            child: CircularProgressIndicator(
              strokeWidth: 3,
              color: Color(0xFF6B3FA0),
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            'Menghubungkan kembali...',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2D2342),
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Memuat daftar kelas dari server...',
            style: TextStyle(fontSize: 12, color: Colors.black54),
          ),
        ],
      ),
    );
  }

  // TAMPILAN 3 & 4: Kelas Tersimpan (2 kelas / 1 kelas)
  Widget _buildSavedListView({required int count}) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Kelas Tersimpan',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2D2342),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFEDE7F6),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '$count kelas',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF6B3FA0),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Banner Mode Offline (muncul saat 2 kelas sesuai desain tengah)
          if (count == 2) ...[
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF8E1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFFFE082)),
              ),
              child: const Row(
                children: [
                  Icon(Icons.wifi_off_rounded, color: Colors.orange, size: 22),
                  SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Mode Offline',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                            color: Color(0xFF8D6E63),
                          ),
                        ),
                        Text(
                          'Menampilkan informasi kelas dari penyimpanan lokal (SQLite).',
                          style: TextStyle(fontSize: 11, color: Colors.black54),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            _buildCourseCard(
              title: 'Basis Data',
              subtitle: '4 SKS • Semester 3',
              icon: Icons.storage_rounded,
              iconBg: const Color(0xFF3F51B5),
              onDelete: () => setState(() => _screenState = 3),
            ),
            const SizedBox(height: 12),
          ],

          // Card Pemrograman Flutter (muncul di 2 kelas & 1 kelas)
          _buildCourseCard(
            title: 'Pemrograman Flutter',
            subtitle: '3 SKS • Semester 4',
            icon: Icons.flutter_dash_rounded,
            iconBg: const Color(0xFF0288D1),
            onDelete: () => setState(() => _screenState = 4),
          ),

          // Banner Hijau "Disimpan di perangkat" (muncul saat 1 kelas)
          if (count == 1) ...[
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFE8F5E9),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFA5D6A7)),
              ),
              child: const Row(
                children: [
                  Icon(Icons.check_circle_rounded, color: Colors.green, size: 22),
                  SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Disimpan di perangkat',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                            color: Color(0xFF2E7D32),
                          ),
                        ),
                        Text(
                          'Informasi kelas dapat diakses meskipun tanpa internet.',
                          style: TextStyle(fontSize: 11, color: Colors.black54),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildCourseCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color iconBg,
    required VoidCallback onDelete,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: Colors.white, size: 28),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                    color: Color(0xFF2D2342),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(fontSize: 12, color: Colors.black54),
                ),
              ],
            ),
          ),
          InkWell(
            onTap: onDelete,
            borderRadius: BorderRadius.circular(10),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFFFFEBEE),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Column(
                children: [
                  Icon(Icons.delete_outline_rounded, color: Colors.red, size: 18),
                  Text(
                    'Hapus',
                    style: TextStyle(fontSize: 10, color: Colors.red),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // TAMPILAN 5: Belum ada kelas tersimpan
  Widget _buildEmptySavedView() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Kelas Tersimpan',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2D2342),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFEDE7F6),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  '0 kelas',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF6B3FA0),
                  ),
                ),
              ),
            ],
          ),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 110,
                  height: 110,
                  decoration: BoxDecoration(
                    color: const Color(0xFFEDE7F6),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: const Icon(
                    Icons.inventory_2_rounded,
                    size: 58,
                    color: Color(0xFF6B3FA0),
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Belum ada kelas\ntersimpan',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2D2342),
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Simpan kelas favorit dari tab Jelajah\nagar informasinya tersedia secara offline.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12, color: Colors.black54),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ==================== BOTTOM NAVIGATION BAR ====================
  Widget _buildBottomNav(bool isTersimpanTab, int savedCount) {
    final String savedLabel = 'Tersimpan ($savedCount)';

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 24),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(
            icon: Icons.explore_rounded,
            label: 'Jelajah',
            isActive: !isTersimpanTab,
            onTap: () => setState(() => _screenState = 0),
          ),
          _buildNavItem(
            icon: Icons.bookmark_rounded,
            label: savedLabel,
            isActive: isTersimpanTab,
            onTap: () => setState(() => _screenState = 2),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required String label,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
            decoration: BoxDecoration(
              color: isActive ? const Color(0xFF6B3FA0) : Colors.transparent,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Icon(
              icon,
              color: isActive ? Colors.white : Colors.grey,
              size: 22,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
              color: isActive ? const Color(0xFF6B3FA0) : Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}