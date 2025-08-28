import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_icon_widget.dart';
import './widgets/account_section_widget.dart';
import './widgets/audio_quality_section_widget.dart';
import './widgets/downloads_section_widget.dart';
import './widgets/help_section_widget.dart';
import './widgets/notifications_section_widget.dart';
import './widgets/playback_section_widget.dart';
import './widgets/privacy_section_widget.dart';
import './widgets/social_section_widget.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  // Mock user data
  final Map<String, dynamic> userData = {
    "userName": "Alex Johnson",
    "userEmail": "alex.johnson@email.com",
    "subscriptionStatus": "Premium",
    "isPremium": true,
    "streamingQuality": "High",
    "downloadQuality": "Lossless",
    "crossfadeDuration": 6.0,
    "gaplessPlayback": true,
    "volumeNormalization": true,
    "storageUsed": "2.4 GB",
    "totalStorage": "32 GB",
    "storagePercentage": 7.5,
    "wifiOnlyDownloads": true,
    "friendActivityVisible": true,
    "sharingEnabled": true,
    "socialMediaIntegration": false,
    "newReleases": true,
    "friendActivity": true,
    "recommendations": true,
    "concertAlerts": false,
    "listeningHistoryEnabled": true,
    "dataSharing": false,
    "appVersion": "3.2.1",
    "hasUpdate": false,
  };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: theme.appBarTheme.backgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: CustomIconWidget(
            iconName: 'arrow_back_ios',
            color: theme.appBarTheme.foregroundColor ??
                theme.colorScheme.onSurface,
            size: 6.w,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Settings',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
            color: theme.appBarTheme.foregroundColor ??
                theme.colorScheme.onSurface,
          ),
        ),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            SizedBox(height: 1.h),

            // Account Section
            AccountSectionWidget(
              userName: userData["userName"] as String,
              userEmail: userData["userEmail"] as String,
              subscriptionStatus: userData["subscriptionStatus"] as String,
              isPremium: userData["isPremium"] as bool,
              onManageSubscription: _handleManageSubscription,
              onUpgrade: _handleUpgrade,
            ),

            // Audio Quality Section
            AudioQualitySectionWidget(
              streamingQuality: userData["streamingQuality"] as String,
              downloadQuality: userData["downloadQuality"] as String,
              isPremium: userData["isPremium"] as bool,
              onStreamingQualityChanged: _handleStreamingQualityChanged,
              onDownloadQualityChanged: _handleDownloadQualityChanged,
            ),

            // Playback Section
            PlaybackSectionWidget(
              crossfadeDuration: userData["crossfadeDuration"] as double,
              gaplessPlayback: userData["gaplessPlayback"] as bool,
              volumeNormalization: userData["volumeNormalization"] as bool,
              onCrossfadeChanged: _handleCrossfadeChanged,
              onGaplessChanged: _handleGaplessChanged,
              onVolumeNormalizationChanged: _handleVolumeNormalizationChanged,
            ),

            // Downloads Section
            DownloadsSectionWidget(
              storageUsed: userData["storageUsed"] as String,
              totalStorage: userData["totalStorage"] as String,
              storagePercentage: userData["storagePercentage"] as double,
              wifiOnlyDownloads: userData["wifiOnlyDownloads"] as bool,
              isPremium: userData["isPremium"] as bool,
              onWifiOnlyChanged: _handleWifiOnlyChanged,
              onCleanupStorage: _handleCleanupStorage,
            ),

            // Social Section
            SocialSectionWidget(
              friendActivityVisible: userData["friendActivityVisible"] as bool,
              sharingEnabled: userData["sharingEnabled"] as bool,
              socialMediaIntegration:
                  userData["socialMediaIntegration"] as bool,
              onFriendActivityChanged: _handleFriendActivityChanged,
              onSharingChanged: _handleSharingChanged,
              onSocialMediaChanged: _handleSocialMediaChanged,
            ),

            // Notifications Section
            NotificationsSectionWidget(
              newReleases: userData["newReleases"] as bool,
              friendActivity: userData["friendActivity"] as bool,
              recommendations: userData["recommendations"] as bool,
              concertAlerts: userData["concertAlerts"] as bool,
              onNewReleasesChanged: _handleNewReleasesChanged,
              onFriendActivityChanged: _handleNotificationFriendActivityChanged,
              onRecommendationsChanged: _handleRecommendationsChanged,
              onConcertAlertsChanged: _handleConcertAlertsChanged,
            ),

            // Privacy Section
            PrivacySectionWidget(
              listeningHistoryEnabled:
                  userData["listeningHistoryEnabled"] as bool,
              dataSharing: userData["dataSharing"] as bool,
              onListeningHistoryChanged: _handleListeningHistoryChanged,
              onDataSharingChanged: _handleDataSharingChanged,
              onDeleteAccount: _handleDeleteAccount,
            ),

            // Help Section
            HelpSectionWidget(
              appVersion: userData["appVersion"] as String,
              hasUpdate: userData["hasUpdate"] as bool,
              onContactSupport: _handleContactSupport,
              onViewFAQ: _handleViewFAQ,
              onCheckUpdate: _handleCheckUpdate,
            ),

            SizedBox(height: 4.h),
          ],
        ),
      ),
    );
  }

  // Account handlers
  void _handleManageSubscription() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Redirecting to subscription management...'),
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
    );
  }

  void _handleUpgrade() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Redirecting to premium upgrade...'),
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
    );
  }

  // Audio quality handlers
  void _handleStreamingQualityChanged(String quality) {
    setState(() {
      userData["streamingQuality"] = quality;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Streaming quality set to $quality')),
    );
  }

  void _handleDownloadQualityChanged(String quality) {
    setState(() {
      userData["downloadQuality"] = quality;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Download quality set to $quality')),
    );
  }

  // Playback handlers
  void _handleCrossfadeChanged(double duration) {
    setState(() {
      userData["crossfadeDuration"] = duration;
    });
  }

  void _handleGaplessChanged(bool enabled) {
    setState(() {
      userData["gaplessPlayback"] = enabled;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
          content:
              Text('Gapless playback ${enabled ? 'enabled' : 'disabled'}')),
    );
  }

  void _handleVolumeNormalizationChanged(bool enabled) {
    setState(() {
      userData["volumeNormalization"] = enabled;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
          content:
              Text('Volume normalization ${enabled ? 'enabled' : 'disabled'}')),
    );
  }

  // Downloads handlers
  void _handleWifiOnlyChanged(bool enabled) {
    setState(() {
      userData["wifiOnlyDownloads"] = enabled;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
          content:
              Text('Wi-Fi only downloads ${enabled ? 'enabled' : 'disabled'}')),
    );
  }

  void _handleCleanupStorage() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Cleaning up storage...'),
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
    );

    // Simulate cleanup
    Future.delayed(Duration(seconds: 2), () {
      setState(() {
        userData["storageUsed"] = "1.8 GB";
        userData["storagePercentage"] = 5.6;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Storage cleanup completed. Freed 0.6 GB')),
      );
    });
  }

  // Social handlers
  void _handleFriendActivityChanged(bool enabled) {
    setState(() {
      userData["friendActivityVisible"] = enabled;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
          content: Text(
              'Friend activity visibility ${enabled ? 'enabled' : 'disabled'}')),
    );
  }

  void _handleSharingChanged(bool enabled) {
    setState(() {
      userData["sharingEnabled"] = enabled;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
          content: Text('Music sharing ${enabled ? 'enabled' : 'disabled'}')),
    );
  }

  void _handleSocialMediaChanged(bool enabled) {
    setState(() {
      userData["socialMediaIntegration"] = enabled;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
          content: Text(
              'Social media integration ${enabled ? 'enabled' : 'disabled'}')),
    );
  }

  // Notification handlers
  void _handleNewReleasesChanged(bool enabled) {
    setState(() {
      userData["newReleases"] = enabled;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
          content: Text(
              'New releases notifications ${enabled ? 'enabled' : 'disabled'}')),
    );
  }

  void _handleNotificationFriendActivityChanged(bool enabled) {
    setState(() {
      userData["friendActivity"] = enabled;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
          content: Text(
              'Friend activity notifications ${enabled ? 'enabled' : 'disabled'}')),
    );
  }

  void _handleRecommendationsChanged(bool enabled) {
    setState(() {
      userData["recommendations"] = enabled;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
          content: Text(
              'Recommendations notifications ${enabled ? 'enabled' : 'disabled'}')),
    );
  }

  void _handleConcertAlertsChanged(bool enabled) {
    setState(() {
      userData["concertAlerts"] = enabled;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
          content: Text('Concert alerts ${enabled ? 'enabled' : 'disabled'}')),
    );
  }

  // Privacy handlers
  void _handleListeningHistoryChanged(bool enabled) {
    setState(() {
      userData["listeningHistoryEnabled"] = enabled;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
          content:
              Text('Listening history ${enabled ? 'enabled' : 'disabled'}')),
    );
  }

  void _handleDataSharingChanged(bool enabled) {
    setState(() {
      userData["dataSharing"] = enabled;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
          content: Text('Data sharing ${enabled ? 'enabled' : 'disabled'}')),
    );
  }

  void _handleDeleteAccount() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Account deletion request submitted'),
        backgroundColor: Colors.red,
      ),
    );
  }

  // Help handlers
  void _handleContactSupport() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Opening support chat...'),
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
    );
  }

  void _handleViewFAQ() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Opening FAQ page...'),
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
    );
  }

  void _handleCheckUpdate() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Checking for updates...'),
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
    );

    Future.delayed(Duration(seconds: 2), () {
      setState(() {
        userData["hasUpdate"] = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('App is up to date!')),
      );
    });
  }
}
