import 'package:flutter/material.dart';

class TeamSection extends StatelessWidget {
  const TeamSection({Key? key}) : super(key: key);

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
                'My Team',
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
          _TeamItem(
            icon: Icons.shopping_bag_outlined,
            title: 'E-commerce Application',
            subtitle: 'Project in Progress',
            avatarPaths: [
              'assets/images/team_avatar1.jpg',
              'assets/images/team_avatar2.jpg',
            ],
          ),
          const SizedBox(height: 8),
          _TeamItem(
            icon: Icons.restaurant_menu,
            title: 'Food Project',
            subtitle: 'Completed',
            avatarPaths: [
              'assets/images/team_avatar3.jpg',
              'assets/images/team_avatar4.jpg',
            ],
          ),
          const SizedBox(height: 8),
          _TeamItem(
            icon: Icons.book_outlined,
            title: 'E-Book Project',
            subtitle: 'Project in Progress',
            avatarPaths: [
              'assets/images/team_avatar5.jpg',
              'assets/images/team_avatar6.jpg',
            ],
          ),
          const SizedBox(height: 8),
          _TeamItem(
            icon: Icons.school_outlined,
            title: 'E-Learning Project',
            subtitle: 'Project in Progress',
            avatarPaths: [
              'assets/images/team_avatar7.jpg',
              'assets/images/team_avatar8.jpg',
            ],
          ),
        ],
      ),
    );
  }
}

class _TeamItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final List<String> avatarPaths;

  const _TeamItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.avatarPaths,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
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
      child: Row(
        children: [
          // 🔵 Ícono circular (corregido)
          Container(
            width: 45,
            height: 45,
            decoration: const BoxDecoration(
              color: Color(0xFF1e3a5f),
              shape: BoxShape.circle, // ← AQUÍ el cambio importante
            ),
            child: Icon(
              icon,
              color: Colors.white,
              size: 22,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.black87,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: Color(0xFF999999),
                    fontSize: 11,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          _AvatarGroupTeam(avatarPaths: avatarPaths),
        ],
      ),
    );
  }
}
  

class _AvatarGroupTeam extends StatelessWidget {
  final List<String> avatarPaths;

  const _AvatarGroupTeam({required this.avatarPaths});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (int i = 0; i < avatarPaths.length && i < 2; i++)
          _AvatarTeam(
            imagePath: avatarPaths[i],
            offset: i == 0 ? 0 : -8,
          ),
      ],
    );
  }
}

class _AvatarTeam extends StatelessWidget {
  final String imagePath;
  final double offset;

  const _AvatarTeam({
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