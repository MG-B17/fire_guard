import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/constant/app_strings.dart';

enum NotificationStatus { active, resolved, falseAlarm }

class NotificationItem {
  final String title;
  final String date;
  final NotificationStatus status;
  final String confidence;
  final String zone;

  NotificationItem({
    required this.title,
    required this.date,
    required this.status,
    required this.confidence,
    required this.zone,
  });
}

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  String _selectedTab = AppStrings.all;

  final List<String> _tabs = [
    AppStrings.all,
    AppStrings.active,
    AppStrings.resolved,
    AppStrings.falseAlarm,
  ];

  final List<NotificationItem> _mockData = [
    NotificationItem(
      title: "Warehouse Section B",
      date: "TODAY • 14:22",
      status: NotificationStatus.active,
      confidence: "98.4%",
      zone: "01",
    ),
    NotificationItem(
      title: "Server Room",
      date: "YESTERDAY • 09:15",
      status: NotificationStatus.resolved,
      confidence: "92.1%",
      zone: "02",
    ),
    NotificationItem(
      title: "Main Entrance",
      date: "OCT 22, 2023 • 18:45",
      status: NotificationStatus.falseAlarm,
      confidence: "85.5%",
      zone: "03",
    ),
    NotificationItem(
      title: "Loading Dock",
      date: "OCT 20, 2023 • 11:30",
      status: NotificationStatus.resolved,
      confidence: "99.2%",
      zone: "04",
    ),
    NotificationItem(
      title: "Office Hallway",
      date: "OCT 18, 2023 • 03:10",
      status: NotificationStatus.resolved,
      confidence: "94.7%",
      zone: "05",
    ),
  ];

  List<NotificationItem> get _filteredData {
    if (_selectedTab == AppStrings.all) return _mockData;
    if (_selectedTab == AppStrings.active) {
      return _mockData.where((e) => e.status == NotificationStatus.active).toList();
    }
    if (_selectedTab == AppStrings.resolved) {
      return _mockData.where((e) => e.status == NotificationStatus.resolved).toList();
    }
    return _mockData.where((e) => e.status == NotificationStatus.falseAlarm).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: _buildAppBar(),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildTabs(),
          const SizedBox(height: 4),
          const Divider(height: 1, color: AppColors.input),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              itemCount: _filteredData.length,
              separatorBuilder: (ctx, index) => const SizedBox(height: 12),
              itemBuilder: (ctx, index) => _buildNotificationCard(_filteredData[index]),
            ),
          ),
        ],
      ),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      backgroundColor: AppColors.card,
      elevation: 0,
      centerTitle: false,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: AppColors.primary),
        onPressed: () => Navigator.pop(context),
      ),
      title: Text(
        AppStrings.history,
        style: const TextStyle(
          color: AppColors.primary,
          fontSize: 20,
          fontWeight: FontWeight.w900,
        ),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.calendar_today_outlined, color: AppColors.primary, size: 20),
          onPressed: () {},
        ),
        const SizedBox(width: 8),
      ],
    );
  }

  Widget _buildTabs() {
    return Container(
      color: AppColors.card,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: _tabs.map((tab) {
            final isSelected = _selectedTab == tab;
            return GestureDetector(
              onTap: () => setState(() => _selectedTab = tab),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: const EdgeInsets.only(right: 12),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary : AppColors.input,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  tab,
                  style: TextStyle(
                    color: isSelected ? AppColors.textWhite : AppColors.textSecondary,
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildNotificationCard(NotificationItem item) {
    Color getStatusColor() {
      switch (item.status) {
        case NotificationStatus.active:
          return AppColors.danger;
        case NotificationStatus.resolved:
          return AppColors.success;
        case NotificationStatus.falseAlarm:
          return AppColors.textSecondary;
      }
    }

    String getStatusString() {
      switch (item.status) {
        case NotificationStatus.active:
          return AppStrings.active;
        case NotificationStatus.resolved:
          return AppStrings.resolved;
        case NotificationStatus.falseAlarm:
          return AppStrings.falseAlarm;
      }
    }

    final statusColor = getStatusColor();
    final statusString = getStatusString();

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.textSecondary.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Thumbnail placeholder
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: AppColors.primaryLight.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Stack(
              children: [
                 const Center(
                  child: Icon(Icons.camera_alt_outlined, color: AppColors.textSecondary, size: 24),
                ),
                Positioned(
                  top: 6,
                  left: 6,
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: statusColor,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.card, width: 1.5),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          // Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      item.date.toUpperCase(),
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textSecondary,
                        letterSpacing: 0.5,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: statusColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        statusString.toUpperCase(),
                        style: TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.w900,
                          color: statusColor,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  item.title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w900,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(Icons.analytics_outlined, color: AppColors.accent, size: 12),
                    const SizedBox(width: 4),
                    Text(
                      item.confidence,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Icon(Icons.location_on_outlined, color: AppColors.textSecondary, size: 12),
                    const SizedBox(width: 4),
                    Text(
                      "${AppStrings.zone} ${item.zone}",
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          const Padding(
            padding: EdgeInsets.only(top: 16.0),
            child: Icon(Icons.chevron_right_rounded, color: AppColors.input, size: 24),
          ),
        ],
      ),
    );
  }
}
