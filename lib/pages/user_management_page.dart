import 'package:flutter/material.dart';

class UserManagementPage extends StatelessWidget {
  const UserManagementPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(),
          const SizedBox(height: 24),
          _buildMetricsSection(),
          const SizedBox(height: 32),
          _buildUserTable(),
          const SizedBox(height: 32),
          _buildRolePermissionsSection(),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      runSpacing: 16,
      children: [
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'User Management',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black87),
            ),
            SizedBox(height: 4),
            Text(
              'Control access, roles, and status for all personnel in the ecosystem.',
              style: TextStyle(fontSize: 14, color: Colors.black54),
            ),
          ],
        ),
        ElevatedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.add, size: 18),
          label: const Text('Add New User'),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF0F204C),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
        ),
      ],
    );
  }

  Widget _buildMetricsSection() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final cardWidth = (constraints.maxWidth - 16) / 2;
        return Wrap(
          spacing: 16,
          runSpacing: 16,
          children: [
            _buildMetricCard('TOTAL PERSONNEL', '1,284', null, cardWidth),
            _buildMetricCard('ACTIVE STATUS', '1,120', null, cardWidth),
            _buildMetricCard('FIELD AGENTS (ASO)', '842', null, cardWidth),
            _buildMetricCard('ADMIN ACCESS', '12', null, cardWidth),
          ],
        );
      },
    );
  }

  Widget _buildMetricCard(String title, String value, String? subtitle, double width) {
    return Container(
      width: width, // Dynamic width for 2 cards per row
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: Colors.black54, letterSpacing: 0.5)),
          const SizedBox(height: 8),
          Text(value, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF0F204C))),
        ],
      ),
    );
  }

  Widget _buildUserTable() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              headingTextStyle: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 12,
                color: Colors.black54,
                letterSpacing: 0.5,
              ),
              dataRowMaxHeight: 70,
              dataRowMinHeight: 60,
              columns: const [
                DataColumn(label: Text('NAME')),
                DataColumn(label: Text('EMAIL ADDRESS')),
                DataColumn(label: Text('ASSIGNED ROLE')),
                DataColumn(label: Text('ACCESS STATUS')),
                DataColumn(label: Text('ACTIONS')),
              ],
              rows: [
                _buildUserRow('John Doe', 'Emp ID: 1001', 'john@bihani.com', 'Admin', true, 'JD', Colors.blue),
                _buildUserRow('Amit Sharma', 'Emp ID: 1002', 'amit.s@bihani.com', 'Manager', true, 'AS', Colors.teal),
                _buildUserRow('Rita Lohani', 'Emp ID: 1003', 'rita@bihani.com', 'Viewer', false, 'RL', Colors.grey),
                _buildUserRow('Prakash K.', 'Emp ID: 1004', 'prakash@bihani.com', 'Viewer', true, 'PK', Colors.blue),
              ],
            ),
          ),
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Showing 1 to 4 of 1,284 Entries', style: TextStyle(fontSize: 12, color: Colors.black54)),
                Row(
                  children: [
                    const Text('Prev', style: TextStyle(fontSize: 12, color: Colors.black54)),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(color: const Color(0xFF0F204C), borderRadius: BorderRadius.circular(4)),
                      child: const Text('1', style: TextStyle(color: Colors.white, fontSize: 12)),
                    ),
                    const SizedBox(width: 8),
                    const Text('2', style: TextStyle(fontSize: 12, color: Colors.black87)),
                    const SizedBox(width: 8),
                    const Text('Next', style: TextStyle(fontSize: 12, color: Colors.black54)),
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  DataRow _buildUserRow(String name, String empId, String email, String role, bool active, String initials, Color color) {
    return DataRow(
      cells: [
        DataCell(Row(
          children: [
            CircleAvatar(backgroundColor: color.withAlpha(40), child: Text(initials, style: TextStyle(color: color, fontWeight: FontWeight.bold))),
            const SizedBox(width: 12),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(empId, style: const TextStyle(fontSize: 12, color: Colors.black54)),
              ],
            ),
          ],
        )),
        DataCell(Text(email)),
        DataCell(
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: role == 'Admin' ? Colors.blue.withAlpha(30) : Colors.orange.withAlpha(30),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              role.toUpperCase(),
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: role == 'Admin' ? Colors.blue.shade700 : Colors.orange.shade700,
              ),
            ),
          ),
        ),
        DataCell(Switch(value: active, onChanged: (v) {}, activeThumbColor: const Color(0xFF0F204C))),
        DataCell(IconButton(icon: const Icon(Icons.more_horiz, color: Colors.black54), onPressed: () {})),
      ],
    );
  }

  Widget _buildRolePermissionsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Role Permissions', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        const Text(
          'Ensure global access menus or strict assignments to new recruits. Rule updates propagate instantly to users in the field network.',
          style: TextStyle(fontSize: 14, color: Colors.black54),
        ),
        const SizedBox(height: 16),
        LayoutBuilder(
          builder: (context, constraints) {
            final cardWidth = (constraints.maxWidth - 16) / 2;
            return Wrap(
              spacing: 16,
              runSpacing: 16,
              children: [
                _buildPermissionCard(Icons.shield_outlined, Colors.blue, 'Manage Administration', 'Full system access and user control.', cardWidth),
                _buildPermissionCard(Icons.dashboard_customize_outlined, Colors.orange, 'ASO Configuration', 'Field settings and module parameters.', cardWidth),
              ],
            );
          },
        )
      ],
    );
  }

  Widget _buildPermissionCard(IconData icon, Color color, String title, String desc, double width) {
    return Container(
      width: width,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: color.withAlpha(30), borderRadius: BorderRadius.circular(8)),
            child: Icon(icon, color: color),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
              const Icon(Icons.chevron_right, color: Colors.black54),
            ],
          ),
          const SizedBox(height: 8),
          Text(desc, style: const TextStyle(fontSize: 12, color: Colors.black54)),
        ],
      ),
    );
  }
}
