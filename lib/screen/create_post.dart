import 'package:flutter/material.dart';

class CreatePostScreen extends StatefulWidget {
  const CreatePostScreen({super.key});

  @override
  State<CreatePostScreen> createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends State<CreatePostScreen> {
  final TextEditingController _controller = TextEditingController();
  bool _hasImage = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggleImage() {
    setState(() => _hasImage = !_hasImage);
  }

  void _submit() {
    if (_controller.text.trim().isEmpty && !_hasImage) return;
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final canPost = _controller.text.trim().isNotEmpty || _hasImage;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            const CircleAvatar(
              radius: 16,
              backgroundImage: AssetImage('assets/images/profil.png'),
            ),
            const SizedBox(width: 8),
            const Text('Semua Orang', style: TextStyle(fontSize: 14)),
          ],
        ),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.access_time)),
          TextButton(
            onPressed: canPost ? _submit : null,
            child: Text(
              'Posting',
              style: TextStyle(
                color: canPost ? Colors.blueAccent : Colors.grey[500],
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 4),

            TextField(
              controller: _controller,
              maxLines: 6,
              textAlignVertical: TextAlignVertical.top,
              decoration: const InputDecoration(
                hintText: 'Bagikan opini Anda...',
                border: InputBorder.none,
              ),
            ),

            if (_hasImage) ...[
              const SizedBox(height: 12),
              Container(
                height: 180,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.white12,
                ),
                child: const Center(
                  child: Icon(Icons.image, size: 56, color: Colors.white54),
                ),
              ),
            ],

            const SizedBox(height: 12),

            Row(
              children: [
                const Spacer(),
                Text(
                  '${_controller.text.length} karakter',
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),
                const SizedBox(width: 8),
                IconButton(
                  onPressed: _toggleImage,
                  icon: Icon(
                    _hasImage ? Icons.image_not_supported : Icons.image,
                    color: Colors.blueAccent,
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.add, color: Colors.grey),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
