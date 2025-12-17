import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import '../models/post_model.dart';
import '../screen/post_detail.dart';

class PostCard extends StatelessWidget {
  final PostModel post;
  const PostCard({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        // Demonstration of Navigator.push (imperative) to a detail page
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => PostDetailScreen(post: post)),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFF242526),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Post
            Row(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundImage: AssetImage(post.profileImage),
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      post.name,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      post.time,
                      style: const TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ],
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.more_vert, color: Colors.grey),
                  onPressed: () {},
                ),
                IconButton(
                  icon: const Icon(Icons.close, color: Colors.grey),
                  onPressed: () {},
                ),
              ],
            ),

            const SizedBox(height: 8),
            ExpandableText(post.caption),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(post.postImage),
            ),

            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: const [
                _PostAction(icon: Icons.thumb_up_alt_outlined, label: 'Suka'),
                _PostAction(icon: Icons.comment_outlined, label: 'Komentar'),
                _PostAction(icon: Icons.share_outlined, label: 'Bagikan'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _PostAction extends StatelessWidget {
  final IconData icon;
  final String label;

  const _PostAction({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: Colors.grey, size: 20),
        const SizedBox(width: 6),
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 13)),
      ],
    );
  }
}

class ExpandableText extends StatefulWidget {
  final String text;
  final int trimLength;

  const ExpandableText(this.text, {this.trimLength = 180, super.key});

  @override
  State<ExpandableText> createState() => _ExpandableTextState();
}

class _ExpandableTextState extends State<ExpandableText> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    final textStyle = const TextStyle(color: Colors.white, fontSize: 14);
    final linkStyle = const TextStyle(
      color: Colors.grey,
      fontWeight: FontWeight.bold,
    );

    // Jika teks lebih pendek dari batas, tampilkan langsung
    if (widget.text.length <= widget.trimLength) {
      return Text(widget.text, style: textStyle);
    }

    // Pisahkan teks pendek dan sisa
    final visibleText = widget.text.substring(0, widget.trimLength);
    final hiddenText = widget.text.substring(widget.trimLength);

    return AnimatedSize(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeInOut,
      child: RichText(
        text: TextSpan(
          style: textStyle,
          children: [
            TextSpan(
              text:
                  isExpanded
                      ? (visibleText + hiddenText)
                      : (visibleText + "... "),
            ),
            TextSpan(
              text: isExpanded ? "sembunyikan" : "Lainnya",
              style: linkStyle,
              recognizer:
                  TapGestureRecognizer()
                    ..onTap = () {
                      setState(() => isExpanded = !isExpanded);
                    },
            ),
          ],
        ),
      ),
    );
  }
}
