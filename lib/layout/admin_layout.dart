import 'package:flutter/material.dart';
import '../pages/user_management_page.dart';
import '../pages/expense_approvals_page.dart';
import '../pages/dealer_visits_page.dart';
import '../pages/attendance_report_page.dart';
import '../pages/dashboard_page.dart';
import '../pages/travel_reports_page.dart';
import '../login_page.dart';

class AdminLayout extends StatefulWidget {
  final int initialIndex;
  const AdminLayout({super.key, this.initialIndex = 0});

  @override
  State<AdminLayout> createState() => _AdminLayoutState();
}

class _AdminLayoutState extends State<AdminLayout> {
  late int _selectedIndex;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialIndex;
  }

  final List<Widget> _pages = [
    const DashboardPage(), // 0
    const AttendanceReportPage(), // 1
    const DealerVisitsPage(), // 2
    const TravelReportsPage(), // 3
    const ExpenseApprovalsPage(), // 4
    const UserManagementPage(), // 5
  ];

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 800;

    return Scaffold(
      appBar: isMobile
          ? AppBar(
              title: const Text('Bihani Ent.', style: TextStyle(color: Color(0xFF0F204C))),
              backgroundColor: Colors.white,
              iconTheme: const IconThemeData(color: Color(0xFF0F204C)),
              elevation: 1,
            )
          : null,
      drawer: isMobile ? _buildSideBar() : null,
      body: Row(
        children: [
          if (!isMobile) SizedBox(width: 250, child: _buildSideBar()),
          Expanded(
            child: Container(
              color: const Color(0xFFF8F9FC), // Light grey background
              child: _pages[_selectedIndex],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSideBar() {
    return Drawer(
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      child: Column(
        children: [
          // Logo Header
          Container(
            padding: const EdgeInsets.fromLTRB(24, 40, 24, 24),
            alignment: Alignment.centerLeft,
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.architecture, color: Color(0xFF0F204C), size: 28),
                    SizedBox(width: 8),
                    Text(
                      'Bihani Ent.',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                        color: Color(0xFF0F204C),
                      ),
                    ),
                  ],
                ),
                Text(
                  'EXECUTIVE COMMAND',
                  style: TextStyle(
                    fontSize: 8,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.0,
                    color: Colors.black54,
                  ),
                ),
              ],
            ),
          ),
          const Divider(),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                _buildNavItem(0, Icons.dashboard_outlined, 'Dashboard'),
                _buildNavItem(1, Icons.calendar_month_outlined, 'Attendance'),
                _buildNavItem(2, Icons.storefront_outlined, 'Dealer Visits'),
                _buildNavItem(3, Icons.flight_takeoff_outlined, 'Travel Reports'),
                _buildNavItem(4, Icons.receipt_long_outlined, 'Expenses'),
                _buildNavItem(5, Icons.group_outlined, 'Users'),
              ],
            ),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.black54),
            title: const Text('Logout', style: TextStyle(color: Colors.black54)),
            onTap: () {
              showDialog(
                context: context,
                builder: (BuildContext context) {
                  return AlertDialog(
                    title: const Text('Confirm Logout', style: TextStyle(fontWeight: FontWeight.bold)),
                    content: const Text('Are you sure you want to exit the application and return to the login screen?'),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    actionsPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Cancel', style: TextStyle(color: Colors.black54)),
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red.shade700,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          elevation: 0,
                        ),
                        onPressed: () {
                          Navigator.pop(context); // Close dialog
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (_) => const LoginPage()),
                          );
                        },
                        child: const Text('Logout', style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                    ],
                  );
                },
              );
            },
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildNavItem(int index, IconData icon, String title) {
    bool isSelected = _selectedIndex == index;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFF0F204C) : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
      ),
      child: ListTile(
        leading: Icon(icon, color: isSelected ? Colors.white : Colors.black54),
        title: Text(
          title,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black87,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        onTap: () {
          setState(() {
            _selectedIndex = index;
          });
          if (MediaQuery.of(context).size.width < 800) {
            Navigator.pop(context);
          }
        },
      ),
    );
  }
}
