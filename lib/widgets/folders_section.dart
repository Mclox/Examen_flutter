import 'package:flutter/material.dart';

class FoldersSection extends StatelessWidget {
  const FoldersSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Folders',
                style: TextStyle(
                  color: Colors.black87,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              TextButton(
                onPressed: () {},
                child: const Text(
                  'View all',
                  style: TextStyle(
                    color: Color(0xFF1e3a5f),
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 45,
                      height: 45,
                      decoration: BoxDecoration(
                        color: const Color(0xFF1e3a5f),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(
                        Icons.folder,
                        color: Colors.white,
                        size: 22,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Dribble Shots',
                            style: TextStyle(
                              color: Colors.black87,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'Created 28 Feb, 2020',
                            style: TextStyle(
                              color: Color(0xFF999999),
                              fontSize: 11,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // _AvatarGroup(),
                  ],
                ),
                const SizedBox(height: 12),
                _AvatarListRow(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// class _AvatarGroup extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         _Avatar(
//           imagePath: 'assets/images/avatar1.jpg',
//           offset: 0,
//         ),
//         _Avatar(
//           imagePath: 'assets/images/avatar2.jpg',
//           offset: -8,
//         ),
//       ],
//     );
//   }
// }

class _AvatarListRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 28,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(left: 0, child: _SmallAvatar(imagePath: 'assets/images/avatar1.jpg')),
          Positioned(left: 18, child: _SmallAvatar(imagePath: 'assets/images/avatar2.jpg')),
          Positioned(left: 36, child: _SmallAvatar(imagePath: 'assets/images/avatar3.jpg')),
        ],
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  final String imagePath;
  final double offset;

  const _Avatar({
    required this.imagePath,
    required this.offset,
  });

  @override
  Widget build(BuildContext context) {
    return Transform.translate(
      offset: Offset(offset, 0),
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white, width: 2),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 4,
            ),
          ],
        ),
        child: ClipOval(
          child: Image.asset(
            imagePath,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                color: const Color(0xFFDDD),
                child: const Icon(
                  Icons.person,
                  size: 14,
                  color: Color(0xFF999),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _SmallAvatar extends StatelessWidget {
  final String imagePath;

  const _SmallAvatar({required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: const Color(0xFFEEE), width: 1.5),
      ),
      child: ClipOval(
        child: Image.asset(
          imagePath,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              color: const Color(0xFFDDD),
              child: const Icon(
                Icons.person,
                size: 12,
                color: Color(0xFF999),
              ),
            );
          },
        ),
      ),
    );
  }
}