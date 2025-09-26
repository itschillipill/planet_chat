import 'package:flutter/material.dart';
import 'package:planet_chat/src/chat/models/messages/message.dart';

class ImageMessageBox extends StatefulWidget {
  final ImageMessage message;
  final Alignment alignment;
  final BoxConstraints constraints;

  const ImageMessageBox({
    super.key,
    required this.message,
    required this.alignment,
    required this.constraints,
  });

  @override
  State<ImageMessageBox> createState() => _ImageMessageBoxState();
}

class _ImageMessageBoxState extends State<ImageMessageBox> {
  void _openPreview(int initialIndex) {
    final pageController = PageController(initialPage: initialIndex);
    int currentPage = initialIndex;

    Navigator.of(context).push(
      PageRouteBuilder(
        opaque: false,
        barrierColor: Colors.black.withOpacity(0.7),
        pageBuilder: (_, __, ___) {
          return StatefulBuilder(
            builder: (context, setState) {
              return Scaffold(
                backgroundColor: Colors.transparent,
                body: SafeArea(
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      PageView.builder(
                        controller: pageController,
                        onPageChanged: (index) {
                          setState(() => currentPage = index);
                        },
                        itemCount: widget.message.imageUrls.length,
                        itemBuilder: (context, index) {
                          return Hero(
                            tag:
                                "image_${widget.message.imageUrls[index]}_${widget.message.timestamp}",
                            child: InteractiveViewer(
                              child: Image.network(
                                widget.message.imageUrls[index],
                                fit: BoxFit.contain,
                              ),
                            ),
                          );
                        },
                      ),
                      Positioned(
                        top: 0,
                        right: 0,
                        child: IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: Icon(
                            Icons.cancel,
                            size: IconTheme.of(context).size! * 1.5,
                          ),
                        ),
                      ),
                      if (currentPage > 0)
                        Positioned(
                          left: 20,
                          child: IconButton(
                            icon: const Icon(
                              Icons.arrow_circle_left_outlined,
                              color: Colors.white,
                              size: 32,
                            ),
                            onPressed: () {
                              pageController.previousPage(
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                              );
                            },
                          ),
                        ),
                      if (currentPage < widget.message.imageUrls.length - 1)
                        Positioned(
                          right: 20,
                          child: IconButton(
                            icon: const Icon(
                              Icons.arrow_circle_right_outlined,
                              color: Colors.white,
                              size: 32,
                            ),
                            onPressed: () {
                              pageController.nextPage(
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                              );
                            },
                          ),
                        ),
                    ],
                  ),
                ),
              );
            },
          );
        },
        transitionsBuilder: (_, anim, __, child) {
          return FadeTransition(opacity: anim, child: child);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final images = widget.message.imageUrls;
    final displayImages = images.take(2).toList();
    final remaining = images.length - displayImages.length;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 8.0),
      child: Align(
        alignment: widget.alignment,
        child: SizedBox(
          height: widget.constraints.maxHeight * 0.25,
          width:
              (widget.constraints.maxHeight * 0.25) +
              (displayImages.length - 1) * 28.0 +
              (remaining > 0 ? 28.0 : 0.0),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              for (int i = 0; i < displayImages.length; i++)
                Positioned(
                  left: i * 28.0,
                  child: GestureDetector(
                    onTap: () => _openPreview(i),
                    child: Hero(
                      tag:
                          "image_${displayImages[i]}_${widget.message.timestamp}}",
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: const [
                            BoxShadow(
                              color: Colors.black26,
                              blurRadius: 6,
                              offset: Offset(2, 3),
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(14),
                          child: Image.network(
                            displayImages[i],
                            height: widget.constraints.maxHeight * 0.25,
                            width: widget.constraints.maxHeight * 0.25,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              if (remaining > 0)
                Positioned(
                  left: displayImages.length * 28.0,
                  child: GestureDetector(
                    onTap: () => _openPreview(0),
                    child: Container(
                      height: widget.constraints.maxHeight * 0.25,
                      width: widget.constraints.maxHeight * 0.25,
                      decoration: BoxDecoration(
                        color: Colors.black54,
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black38,
                            blurRadius: 6,
                            offset: Offset(2, 3),
                          ),
                        ],
                      ),
                      child: Center(
                        child: Text(
                          "+$remaining",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
