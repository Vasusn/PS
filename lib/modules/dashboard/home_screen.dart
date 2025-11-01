import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:prithvi_sahay/modules/schedule_tasks/screens/schedule_tasks_screen.dart';
import '../profile/edit_profile_screen.dart';
import '../ai_chat/ai_chat_screen.dart';
import '../weather/weather_screen.dart';
import '../camera_control/camera_control_screen.dart';
import '../community_forum/screens/community_forum_screen.dart';
import '../../l10n/app_localizations.dart';
import '../settings/language_selection_screen.dart';
import '../../widgets/common/quick_action_tile.dart';
import '../../widgets/common/profile_option.dart';
import '../../providers/auth_provider.dart';
import '../../providers/user_provider.dart';
import '../../widgets/auth_wrapper.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  static const List<Widget> _pages = <Widget>[
    _HomePage(),
    _CropsPage(),
    WeatherScreen(),
    _ProfilePage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppLocalizations.of(context)!.appTitle,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF4CAF50),
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {
              // Handle notifications
            },
          ),
        ],
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: const Icon(Icons.home_outlined),
            activeIcon: const Icon(Icons.home),
            label: AppLocalizations.of(context)!.home,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.agriculture_outlined),
            activeIcon: const Icon(Icons.agriculture),
            label: AppLocalizations.of(context)!.crops,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.cloud_outlined),
            activeIcon: const Icon(Icons.cloud),
            label: AppLocalizations.of(context)!.weather,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.person_outline),
            activeIcon: const Icon(Icons.person),
            label: AppLocalizations.of(context)!.profile,
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: const Color(0xFF4CAF50),
        unselectedItemColor: Colors.grey,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
      ),
      // Floating action button to quickly edit profile (visible on Profile tab)
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const AIChatScreen(),
                  ),
                );
              },
              backgroundColor: const Color(0xFF4CAF50),
              foregroundColor: Colors.white,
              tooltip: AppLocalizations.of(context)!.aiAssistant,
              child: const Icon(Icons.smart_toy)
            )
          ,
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }
}

// Home Page
class _HomePage extends StatelessWidget {
  const _HomePage();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Quick Actions
            Text(
              AppLocalizations.of(context)!.quickActions,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            
            // Quick Action List
            // Crop Health Monitor
            QuickActionTile(
              emoji: '🌾',
              title: AppLocalizations.of(context)!.cropHealthMonitor,
              subtitle: AppLocalizations.of(context)!.scanIdentifyPlants,
              backgroundColor: Colors.green,
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('${AppLocalizations.of(context)!.cropHealthMonitor} ${AppLocalizations.of(context)!.comingSoon}'),
                  ),
                );
              },
            ),
            const SizedBox(height: 12),
            
            // Live Camera Feed
            QuickActionTile(
              emoji: '📹',
              title: AppLocalizations.of(context)!.liveCameraFeed,
              subtitle: AppLocalizations.of(context)!.realtimeFieldMonitoring,
              backgroundColor: Colors.blue,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const CameraControlScreen(),
                  ),
                );
              },
            ),
            const SizedBox(height: 12),
            
            // Schedule Tasks
            QuickActionTile(
              emoji: '🕒',
              title: AppLocalizations.of(context)!.scheduleTasks,
              subtitle: AppLocalizations.of(context)!.irrigationPesticideTiming,
              backgroundColor: Colors.orange,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ScheduleTasksScreen(),
                  ),
                );
              },
            ),
            const SizedBox(height: 12),
            
            // Control Devices
            QuickActionTile(
              emoji: '⚙️',
              title: AppLocalizations.of(context)!.controlDevices,
              subtitle: AppLocalizations.of(context)!.switchIrrigationPumps,
              backgroundColor: Colors.purple,
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('${AppLocalizations.of(context)!.controlDevices} ${AppLocalizations.of(context)!.comingSoon}'),
                  ),
                );
              },
            ),
            const SizedBox(height: 12),
            
            // Analytics & Reports
            QuickActionTile(
              emoji: '📊',
              title: AppLocalizations.of(context)!.analyticsReports,
              subtitle: AppLocalizations.of(context)!.moistureYieldPatterns,
              backgroundColor: Colors.teal,
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('${AppLocalizations.of(context)!.analyticsReports} ${AppLocalizations.of(context)!.comingSoon}'),
                  ),
                );
              },
            ),
            const SizedBox(height: 12),
            
            // Animal Detection Alerts
            QuickActionTile(
              emoji: '🐾',
              title: AppLocalizations.of(context)!.animalDetectionAlerts,
              subtitle: AppLocalizations.of(context)!.realtimeNotifications,
              backgroundColor: Colors.red,
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('${AppLocalizations.of(context)!.animalDetectionAlerts} ${AppLocalizations.of(context)!.comingSoon}'),
                  ),
                );
              },
            ),
            const SizedBox(height: 12),
            
            // Community Forum
            QuickActionTile(
              emoji: '💬',
              title: AppLocalizations.of(context)!.communityForum,
              subtitle: AppLocalizations.of(context)!.farmersShareConnect,
              backgroundColor: Colors.indigo,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const CommunityForumScreen(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

// Crops Page
class _CropsPage extends StatelessWidget {
  const _CropsPage();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.agriculture,
            size: 100,
            color: Colors.grey.shade300,
          ),
          const SizedBox(height: 16),
          Text(
            AppLocalizations.of(context)!.cropsManagement,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            AppLocalizations.of(context)!.comingSoon,
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey.shade500,
            ),
          ),
        ],
      ),
    );
  }
}

// Profile Page
class _ProfilePage extends StatelessWidget {
  const _ProfilePage();

  @override
  Widget build(BuildContext context) {
    return Consumer2<AuthProvider, UserProvider>(
      builder: (context, authProvider, userProvider, _) {
        final user = authProvider.user;
        final userData = userProvider.currentUser;
        
        return SingleChildScrollView(
          child: Column(
            children: [
              // Profile Header
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF4CAF50), Color(0xFF2E7D32)],
                  ),
                ),
                child: Column(
                  children: [
                    // Profile Picture
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            blurRadius: 10,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: CircleAvatar(
                        radius: 50,
                        backgroundColor: Colors.grey.shade200,
                        child: const Icon(
                          Icons.person,
                          size: 50,
                          color: Color(0xFF4CAF50),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      userData?.name ?? user?.displayName ?? AppLocalizations.of(context)!.farmerName,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      userData?.email ?? user?.email ?? AppLocalizations.of(context)!.farmerEmail,
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.white70,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.verified_user,
                            size: 16,
                            color: Colors.white,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            AppLocalizations.of(context)!.verifiedFarmer,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

          // Profile Options
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppLocalizations.of(context)!.accountSettings,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 12),
                
                // Edit Profile
                ProfileOption(
                  icon: Icons.edit,
                  title: AppLocalizations.of(context)!.editProfile,
                  subtitle: AppLocalizations.of(context)!.updatePersonalInfo,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const EditProfileScreen(),
                      ),
                    );
                  },
                ),
                
                // My Farm
                ProfileOption(
                  icon: Icons.agriculture,
                  title: AppLocalizations.of(context)!.myFarmDetails,
                  subtitle: AppLocalizations.of(context)!.manageFarmInfo,
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(AppLocalizations.of(context)!.farmDetailsComingSoon)),
                    );
                  },
                ),
                
                // Notifications
                ProfileOption(
                  icon: Icons.notifications_outlined,
                  title: AppLocalizations.of(context)!.notifications,
                  subtitle: AppLocalizations.of(context)!.manageNotificationPrefs,
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(AppLocalizations.of(context)!.notificationsComingSoon)),
                    );
                  },
                ),
                
                // Language
                ProfileOption(
                  icon: Icons.language,
                  title: AppLocalizations.of(context)!.language,
                  subtitle: AppLocalizations.of(context)!.changeAppLanguage,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const LanguageSelectionScreen(),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 24),
                Text(
                  AppLocalizations.of(context)!.resources,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 12),
                
                // Help & Support
                ProfileOption(
                  icon: Icons.help_outline,
                  title: AppLocalizations.of(context)!.helpSupport,
                  subtitle: AppLocalizations.of(context)!.getHelpSupport,
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(AppLocalizations.of(context)!.helpSupportComingSoon)),
                    );
                  },
                ),
                
                // About
                ProfileOption(
                  icon: Icons.info_outline,
                  title: AppLocalizations.of(context)!.aboutApp,
                  subtitle: AppLocalizations.of(context)!.version,
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(AppLocalizations.of(context)!.aboutComingSoon)),
                    );
                  },
                ),
                
                // Privacy Policy
                ProfileOption(
                  icon: Icons.privacy_tip_outlined,
                  title: AppLocalizations.of(context)!.privacyPolicy,
                  subtitle: AppLocalizations.of(context)!.readPrivacyPolicy,
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(AppLocalizations.of(context)!.privacyPolicyComingSoon)),
                    );
                  },
                ),
                
              

                const SizedBox(height: 24),
                
                // Logout Button
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: ElevatedButton.icon(
                    onPressed: () {
                      _showLogoutDialog(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    icon: const Icon(Icons.logout),
                    label: Text(
                      AppLocalizations.of(context)!.logout,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ],
      ),
        );
      },
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: Text(AppLocalizations.of(context)!.logout),
          content: Text(AppLocalizations.of(context)!.logoutConfirm),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
              },
              child: Text(AppLocalizations.of(context)!.cancel),
            ),
            ElevatedButton(
              onPressed: () async {
                Navigator.of(dialogContext).pop();
                
                // Show loading indicator
                showDialog(
                  context: context,
                  barrierDismissible: false,
                  builder: (BuildContext context) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  },
                );
                
                // Perform logout
                final authProvider = Provider.of<AuthProvider>(context, listen: false);
                final userProvider = Provider.of<UserProvider>(context, listen: false);
                final success = await authProvider.signOut();
                
                // Clear user data
                if (success) {
                  userProvider.clearUserData();
                }
                
                // Remove loading indicator
                if (context.mounted) {
                  Navigator.of(context).pop();
                }
                
                if (success) {
                  // Navigate to AuthWrapper which will redirect to login
                  if (context.mounted) {
                    Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(builder: (context) => const AuthWrapper()),
                      (route) => false,
                    );
                  }
                } else {
                  // Show error message
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(authProvider.errorMessage ?? 'Failed to logout'),
                        backgroundColor: Colors.red,
                      ),
                    );
                  }
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              child: Text(AppLocalizations.of(context)!.logout),
            ),
          ],
        );
      },
    );
  }
}
