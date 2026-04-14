import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/di/injector_container.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../history/presentation/bloc/history_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final user = sl<FirebaseAuth>().currentUser;

    return Scaffold(
      backgroundColor: GymBotColors.background,
      body: CustomScrollView(
        slivers: [
          _buildSliverAppBar(user),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: BlocBuilder<HistoryBloc, HistoryState>(
                builder: (context, state) {
                  int totalMins = 0;
                  int workoutCount = 0;

                  if (state is HistoryLoaded) {
                    workoutCount = state.history.length;
                    totalMins = state.history.fold(0, (sum, item) => sum + item.totalMinutes);
                  }

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("Your Activity", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 15),
                      _buildStatsGrid(totalMins, workoutCount),
                      const SizedBox(height: 30),
                      _buildSettingsSection(context),
                    ],
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSliverAppBar(User? user) {
    return SliverAppBar(
      expandedHeight: 280,
      pinned: true,
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [GymBotColors.primary, GymBotColors.secondary],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 40),
              const CircleAvatar(
                radius: 50,
                backgroundColor: Colors.white,
                child: Icon(Icons.person, size: 60, color: GymBotColors.textPrimary),
              ),
              const SizedBox(height: 15),
              Text(user?.displayName ?? "Champion",
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: GymBotColors.textPrimary)),
              Text(user?.email ?? "", style: const TextStyle(color: GymBotColors.textSecondary)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatsGrid(int totalMins, int count) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 15,
      mainAxisSpacing: 15,
      childAspectRatio: 1.5,
      children: [
        _buildStatCard("Total Workouts", count.toString(), Icons.bolt, Colors.orange),
        _buildStatCard("Total Hours", (totalMins / 60).toStringAsFixed(1), Icons.timer, Colors.blue),
        _buildStatCard("Avg. Duration", count == 0 ? "0" : (totalMins / count).toStringAsFixed(0), Icons.analytics, Colors.purple),
        _buildStatCard("Calories (est.)", (totalMins * 8).toString(), Icons.local_fire_department, Colors.red),
      ],
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: color.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 20),
          const Spacer(),
          Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          Text(title, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildSettingsSection(BuildContext context) {
    return Column(
      children: [
        _settingsTile("Edit Profile", Icons.edit_note_rounded, () {}),
        _settingsTile("Reminders", Icons.notifications_active_outlined, () {}),
        _settingsTile("Privacy Policy", Icons.privacy_tip_outlined, () {}),
        const SizedBox(height: 20),
        _settingsTile("Logout", Icons.logout_rounded, () => sl<FirebaseAuth>().signOut(), isDestructive: true),
      ],
    );
  }

  Widget _settingsTile(String title, IconData icon, VoidCallback onTap, {bool isDestructive = false}) {
    return ListTile(
      onTap: onTap,
      leading: Icon(icon, color: isDestructive ? Colors.red : GymBotColors.textPrimary),
      title: Text(title, style: TextStyle(color: isDestructive ? Colors.red : GymBotColors.textPrimary, fontWeight: FontWeight.w500)),
      trailing: const Icon(Icons.chevron_right, size: 20),
    );
  }
}