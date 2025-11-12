import 'package:flutter/material.dart';
import '../widgets/profile_stats_card.dart';
import '../widgets/folders_section.dart';
import '../widgets/team_section.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: MediaQuery.of(context).padding.top),
            const ProfileStatsCard(),
            const SizedBox(height: 32),
            const FoldersSection(),
            const SizedBox(height: 24),
            const TeamSection(),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}