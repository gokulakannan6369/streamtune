import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

enum CustomTabBarVariant {
  standard,
  scrollable,
  segmented,
}

class CustomTabBar extends StatelessWidget implements PreferredSizeWidget {
  final CustomTabBarVariant variant;
  final List<String> tabs;
  final TabController? controller;
  final Function(int)? onTap;
  final bool isScrollable;
  final Color? indicatorColor;
  final Color? labelColor;
  final Color? unselectedLabelColor;
  final double? indicatorWeight;
  final EdgeInsetsGeometry? labelPadding;

  const CustomTabBar({
    super.key,
    this.variant = CustomTabBarVariant.standard,
    required this.tabs,
    this.controller,
    this.onTap,
    this.isScrollable = false,
    this.indicatorColor,
    this.labelColor,
    this.unselectedLabelColor,
    this.indicatorWeight,
    this.labelPadding,
  });

  @override
  Widget build(BuildContext context) {
    switch (variant) {
      case CustomTabBarVariant.standard:
        return _buildStandardTabBar(context);
      case CustomTabBarVariant.scrollable:
        return _buildScrollableTabBar(context);
      case CustomTabBarVariant.segmented:
        return _buildSegmentedTabBar(context);
    }
  }

  Widget _buildStandardTabBar(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        border: Border(
          bottom: BorderSide(
            color: theme.colorScheme.outline.withValues(alpha: 0.2),
            width: 1,
          ),
        ),
      ),
      child: TabBar(
        controller: controller,
        onTap: onTap,
        isScrollable: isScrollable,
        indicatorColor: indicatorColor ?? theme.colorScheme.primary,
        labelColor: labelColor ?? theme.colorScheme.primary,
        unselectedLabelColor: unselectedLabelColor ??
            theme.colorScheme.onSurface.withValues(alpha: 0.6),
        indicatorWeight: indicatorWeight ?? 3.0,
        indicatorSize: TabBarIndicatorSize.label,
        labelPadding:
            labelPadding ?? const EdgeInsets.symmetric(horizontal: 16),
        labelStyle: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w400,
        ),
        tabs: tabs.map((tab) => Tab(text: tab)).toList(),
      ),
    );
  }

  Widget _buildScrollableTabBar(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      height: 48,
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        border: Border(
          bottom: BorderSide(
            color: theme.colorScheme.outline.withValues(alpha: 0.2),
            width: 1,
          ),
        ),
      ),
      child: TabBar(
        controller: controller,
        onTap: onTap,
        isScrollable: true,
        tabAlignment: TabAlignment.start,
        indicatorColor: indicatorColor ?? theme.colorScheme.primary,
        labelColor: labelColor ?? theme.colorScheme.primary,
        unselectedLabelColor: unselectedLabelColor ??
            theme.colorScheme.onSurface.withValues(alpha: 0.6),
        indicatorWeight: indicatorWeight ?? 3.0,
        indicatorSize: TabBarIndicatorSize.label,
        labelPadding: const EdgeInsets.symmetric(horizontal: 20),
        labelStyle: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w400,
        ),
        tabs: tabs.map((tab) => Tab(text: tab)).toList(),
      ),
    );
  }

  Widget _buildSegmentedTabBar(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      height: 48,
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: theme.colorScheme.outline.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: TabBar(
        controller: controller,
        onTap: onTap,
        indicator: BoxDecoration(
          color: theme.colorScheme.primary,
          borderRadius: BorderRadius.circular(22),
        ),
        indicatorSize: TabBarIndicatorSize.tab,
        indicatorPadding: const EdgeInsets.all(4),
        labelColor: theme.colorScheme.onPrimary,
        unselectedLabelColor:
            theme.colorScheme.onSurface.withValues(alpha: 0.6),
        dividerColor: Colors.transparent,
        labelStyle: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
        unselectedLabelStyle: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w400,
        ),
        tabs: tabs.map((tab) => Tab(text: tab)).toList(),
      ),
    );
  }

  @override
  Size get preferredSize {
    switch (variant) {
      case CustomTabBarVariant.standard:
      case CustomTabBarVariant.scrollable:
        return const Size.fromHeight(48);
      case CustomTabBarVariant.segmented:
        return const Size.fromHeight(80); // Includes margin
    }
  }
}

// Helper widget for creating tab bar views with custom styling
class CustomTabBarView extends StatelessWidget {
  final TabController? controller;
  final List<Widget> children;
  final EdgeInsetsGeometry? padding;

  const CustomTabBarView({
    super.key,
    this.controller,
    required this.children,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: TabBarView(
        controller: controller,
        children: children.map((child) {
          return Container(
            padding: padding ?? const EdgeInsets.all(16),
            child: child,
          );
        }).toList(),
      ),
    );
  }
}

// Predefined tab configurations for common music app sections
class MusicTabConfigurations {
  static const List<String> homeScreenTabs = [
    'For You',
    'Recently Played',
    'Made for You',
    'Charts',
  ];

  static const List<String> searchScreenTabs = [
    'All',
    'Songs',
    'Artists',
    'Albums',
    'Playlists',
  ];

  static const List<String> libraryScreenTabs = [
    'Playlists',
    'Artists',
    'Albums',
    'Downloaded',
  ];

  static const List<String> genreTabs = [
    'Pop',
    'Rock',
    'Hip-Hop',
    'Electronic',
    'Jazz',
    'Classical',
  ];
}
