import 'package:flutter/material.dart';

class GestureGuideScreen extends StatelessWidget {
  const GestureGuideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Panduan Gesture')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Human–Computer Interaction (HCI)',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Interaksi sentuh (touch interaction) adalah bagian penting dari HCI untuk aplikasi mobile. '
              'Gesture memberikan cara alami bagi pengguna untuk berinteraksi — mereka penuh konteks, cepat, dan mudah dipelajari.',
            ),
            const SizedBox(height: 16),

            const Text(
              'Daftar Gesture Standar',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            _gestureTile('Tap', 'Sentuhan singkat dengan satu jari.'),
            _gestureTile(
              'Double Tap',
              'Dua kali tap cepat; sering dipakai untuk like atau zoom.',
            ),
            _gestureTile(
              'Long Press',
              'Tekan dan tahan; memunculkan menu konteks atau opsi tambahan.',
            ),
            _gestureTile(
              'Swipe Up',
              'Geser ke atas — biasanya untuk scroll atau membuka konten lebih lanjut.',
            ),
            _gestureTile(
              'Swipe Down',
              'Geser ke bawah — refresh atau kembali ke atas halaman.',
            ),
            _gestureTile(
              'Swipe Left',
              'Geser ke kiri — navigasi ke item/halaman berikutnya.',
            ),
            _gestureTile(
              'Swipe Right',
              'Geser ke kanan — navigasi ke item/halaman sebelumnya.',
            ),
            _gestureTile(
              'Pinch',
              'Menyatukan dua jari (scale down) — memperkecil tampilan.',
            ),
            _gestureTile(
              'Zoom',
              'Membuka dua jari (scale up) — memperbesar tampilan.',
            ),
            _gestureTile(
              'Rotate',
              'Memutar dua jari — memutar konten jika didukung.',
            ),

            const SizedBox(height: 16),
            const Text(
              'Contoh Penerapan di Aplikasi (fitur)',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text('• Tap → membuka link atau membuka detail posting.'),
            const Text('• Double Tap → like / favorit link.'),
            const Text('• Long Press → menampilkan opsi (copy link / share).'),
            const Text(
              '• Swipe Up / Down → scroll halaman link atau menampilkan lebih banyak konten.',
            ),
            const Text(
              '• Swipe Left / Right → navigasi antar halaman atau antar posting.',
            ),
            const Text(
              '• Pinch / Zoom → zoom preview konten (gambar, dokumen).',
            ),
            const Text('• Rotate → memutar preview konten jika diperlukan.'),

            const SizedBox(height: 16),
            const Text(
              'Catatan Teknis (implementasi Flutter)',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              '''• Gunakan `GestureDetector` untuk mendeteksi `onTap`, `onDoubleTap`, `onLongPress`, dan `onHorizontalDrag`.
• Untuk pinch/zoom dan rotate gunakan `onScaleStart`/`onScaleUpdate` pada `GestureDetector` atau `InteractiveViewer` untuk zoom/pan.
• Swipe untuk navigasi bisa ditangani oleh `PageView` atau deteksi drag dengan threshold kecepatan.
• Pertimbangkan affordance visual (ikon, tooltips) dan feedback (haptic, snackbar) untuk membantu pengguna memahami hasil gesture.''',
            ),

            const SizedBox(height: 16),
            const Text(
              'Rekomendasi UX',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              '• Tampilkan hint onboarding singkat untuk gesture non-standar.',
            ),
            const Text(
              '• Pastikan gesture tidak konflik (mis. double tap vs single tap).',
            ),
            const Text(
              '• Sediakan alternatif aksesibilitas untuk pengguna yang tidak dapat melakukan gesture kompleks.',
            ),

            const SizedBox(height: 24),
            Center(
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Tutup'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _gestureTile(String title, String desc) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: const Color(0xFF2A2B2C),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: Text(
                title[0],
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(desc, style: const TextStyle(color: Colors.grey)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
