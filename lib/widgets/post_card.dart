import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/post_model.dart';
import '../screen/post_detail.dart';

class PostCard extends StatefulWidget {
  final PostModel post;
  const PostCard({super.key, required this.post});

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  bool isLiked = false;
  bool _showLikeAnim = false;

  void _openDetail() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => PostDetailScreen(post: widget.post)),
    );
  }

  void _showLongPressOptions() {
    showModalBottomSheet(
      context: context,
      builder:
          (_) => SafeArea(
            child: Wrap(
              children: [
                ListTile(
                  leading: const Icon(Icons.copy),
                  title: const Text('Copy link'),
                  onTap: () {
                    Clipboard.setData(
                      ClipboardData(text: widget.post.postImage),
                    );
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Link disalin')),
                    );
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.share),
                  title: const Text('Share'),
                  onTap: () {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Menu share (placeholder)')),
                    );
                  },
                ),
              ],
            ),
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final post = widget.post;

    return GestureDetector(
      onTap: _openDetail,
      onDoubleTap: () {
        HapticFeedback.mediumImpact();
        setState(() {
          isLiked = !isLiked;
          _showLikeAnim = isLiked;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(isLiked ? 'Suka' : 'Batal suka')),
        );
        if (_showLikeAnim) {
          Timer(const Duration(milliseconds: 700), () {
            setState(() => _showLikeAnim = false);
          });
        }
      },
      onLongPress: _showLongPressOptions,
      onHorizontalDragEnd: (details) {
        final velocity = details.primaryVelocity ?? 0.0;
        if (velocity < -300) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Swipe Left — navigasi berikutnya')),
          );
        } else if (velocity > 300) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Swipe Right — navigasi sebelumnya')),
          );
        }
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

            // Image with pinch/zoom/pan using InteractiveViewer and heart animation on double-tap
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  InteractiveViewer(
                    maxScale: 4.0,
                    minScale: 1.0,
                    panEnabled: true,
                    scaleEnabled: true,
                    child: Image.asset(post.postImage),
                  ),
                  IgnorePointer(
                    child: AnimatedOpacity(
                      opacity: _showLikeAnim ? 1.0 : 0.0,
                      duration: const Duration(milliseconds: 250),
                      child: TweenAnimationBuilder<double>(
                        tween: Tween(
                          begin: _showLikeAnim ? 0.6 : 1.2,
                          end: _showLikeAnim ? 1.0 : 0.6,
                        ),
                        duration: const Duration(milliseconds: 250),
                        builder: (context, scale, child) {
                          return Transform.scale(scale: scale, child: child);
                        },
                        child: Icon(
                          Icons.favorite,
                          color: Color.fromRGBO(255, 255, 255, 0.9),
                          size: 96,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _PostAction(
                  icon:
                      isLiked
                          ? Icons.thumb_up_alt
                          : Icons.thumb_up_alt_outlined,
                  label: 'Suka',
                ),
                const _PostAction(
                  icon: Icons.comment_outlined,
                  label: 'Komentar',
                ),
                const _PostAction(icon: Icons.share_outlined, label: 'Bagikan'),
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
              text: isExpanded ? '$visibleText$hiddenText' : '$visibleText... ',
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
