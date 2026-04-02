import 'package:flutter/material.dart';

class AttendanceReportPage extends StatefulWidget {
  const AttendanceReportPage({super.key});

  @override
  State<AttendanceReportPage> createState() => _AttendanceReportPageState();
}

class _AttendanceReportPageState extends State<AttendanceReportPage> {
  String searchQuery = '';
  String selectedMonth = 'All Months';
  String selectedRole = 'All Roles';

  final List<String> months = [
    'All Months', 'January', 'February', 'March', 'April', 'May', 'June',
    'July', 'August', 'September', 'October', 'November', 'December'
  ];

  final List<String> roles = ['All Roles', 'ASO', 'Manager', 'Viewer'];

  final List<Map<String, dynamic>> allAttendanceData = [
    {
      'name': 'Arun Sharma',
      'initials': 'AS',
      'avatarColor': Colors.blue,
      'date': 'Oct 24, 2023',
      'month': 'October',
      'punchIn': '08:50 AM',
      'punchOut': '06:10 PM',
      'location': 'South Ex, Delhi',
      'status': 'PRESENT',
      'statusColor': Colors.green,
      'role': 'ASO',
    },
    {
      'name': 'Rajesh Kumar',
      'initials': 'RK',
      'avatarColor': Colors.orange,
      'date': 'Oct 24, 2023',
      'month': 'October',
      'punchIn': '09:45 AM',
      'punchOut': '06:00 PM',
      'location': 'North Avenue, CP',
      'status': 'ACTIVE ONLINE',
      'statusColor': Colors.orange,
      'role': 'Manager',
    },
    {
      'name': 'Divya Rani',
      'initials': 'DR',
      'avatarColor': Colors.purple,
      'date': 'Oct 24, 2023',
      'month': 'October',
      'punchIn': '08:55 AM',
      'punchOut': '05:45 PM',
      'location': 'Gurugram Office',
      'status': 'PRESENT',
      'statusColor': Colors.green,
      'role': 'Viewer',
    },
    {
      'name': 'Manish Kapoor',
      'initials': 'MK',
      'avatarColor': Colors.grey,
      'date': 'Oct 24, 2023',
      'month': 'October',
      'punchIn': '--:--',
      'punchOut': '--:--',
      'location': 'Remote',
      'status': 'ABSENT',
      'statusColor': Colors.red,
      'role': 'ASO',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Attendance Report', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black87)),
          const SizedBox(height: 24),
          _buildMetricsRow(),
          const SizedBox(height: 32),
          _buildTableCard(),
        ],
      ),
    );
  }

  Widget _buildMetricsRow() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final cardWidth = (constraints.maxWidth - 16) / 2;
        return Wrap(
          spacing: 16,
          runSpacing: 16,
          children: [
            _buildMetricCard('TOTAL EMPLOYEES', '124', const Color(0xFF0F204C), cardWidth),
            _buildMetricCard('PRESENT TODAY', '118', Colors.blue, cardWidth),
            _buildMetricCard('ON LEAVE', '4', Colors.orange, cardWidth),
            _buildMetricCard('LATE CHECK-INS', '2', Colors.red, cardWidth),
          ],
        );
      },
    );
  }

  Widget _buildMetricCard(String title, String value, Color valueColor, double width) {
    return Container(
      width: width,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey.shade200)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: Colors.black54, letterSpacing: 0.5)),
          const SizedBox(height: 8),
          Text(value, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: valueColor)),
        ],
      ),
    );
  }

  Widget _buildTableCard() {
    return Container(
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey.shade200)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildFiltersRow(),
          const Divider(height: 1),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              headingTextStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Colors.black54, letterSpacing: 0.5),
              columns: const [
                DataColumn(label: Text('EMPLOYEE NAME')),
                DataColumn(label: Text('DATE')),
                DataColumn(label: Text('PUNCH IN')),
                DataColumn(label: Text('PUNCH OUT')),
                DataColumn(label: Text('LOCATION')),
                DataColumn(label: Text('STATUS')),
              ],
              rows: allAttendanceData.where((row) {
                final matchQuery = row['name'].toString().toLowerCase().contains(searchQuery.toLowerCase());
                final matchMonth = selectedMonth == 'All Months' || row['month'] == selectedMonth;
                final matchRole = selectedRole == 'All Roles' || row['role'] == selectedRole;
                return matchQuery && matchMonth && matchRole;
              }).map((row) {
                return _buildAttendanceRow(
                  row['name'],
                  row['initials'],
                  row['avatarColor'],
                  row['date'],
                  row['punchIn'],
                  row['punchOut'],
                  row['location'],
                  row['status'],
                  row['statusColor'],
                );
              }).toList(),
            ),
          ),
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Showing 1 to 4 of 124 entries', style: TextStyle(fontSize: 12, color: Colors.black54)),
                Row(
                  children: [
                    const Text('Prev', style: TextStyle(fontSize: 12, color: Colors.black54)),
                    const SizedBox(width: 8),
                    Container(padding: const EdgeInsets.all(6), decoration: BoxDecoration(color: const Color(0xFF0F204C), borderRadius: BorderRadius.circular(4)), child: const Text('1', style: TextStyle(color: Colors.white, fontSize: 12))),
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

  Widget _buildFiltersRow() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Wrap(
        spacing: 16,
        runSpacing: 16,
        alignment: WrapAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSearchField(),
              const SizedBox(height: 16),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildDropdownFilter(
                      hint: 'Filter Month',
                      value: selectedMonth,
                      items: months,
                      icon: Icons.calendar_today,
                      onChanged: (val) => setState(() => selectedMonth = val!),
                      width: 160,
                    ),
                    const SizedBox(width: 16),
                    _buildDropdownFilter(
                      hint: 'Filter Role',
                      value: selectedRole,
                      items: roles,
                      icon: Icons.work_outline,
                      onChanged: (val) => setState(() => selectedRole = val!),
                      width: 160,
                    ),
                  ],
                ),
              ),
            ],
          ),
          PopupMenuButton<String>(
            onSelected: (value) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('$value Report generated successfully.'),
                  backgroundColor: const Color(0xFF0F204C),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            offset: const Offset(0, 45),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'Excel/CSV',
                child: Row(
                  children: [
                    Icon(Icons.table_chart, size: 18, color: Colors.green),
                    SizedBox(width: 12),
                    Text('Export to Excel/CSV', style: TextStyle(fontSize: 13)),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'PDF',
                child: Row(
                  children: [
                    Icon(Icons.picture_as_pdf, size: 18, color: Colors.red),
                    SizedBox(width: 12),
                    Text('Download as PDF', style: TextStyle(fontSize: 13)),
                  ],
                ),
              ),
            ],
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: const Color(0xFF0F204C),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.download, size: 16, color: Colors.white),
                  SizedBox(width: 8),
                  Text(
                    'Export Reports',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13),
                  ),
                  SizedBox(width: 4),
                  Icon(Icons.arrow_drop_down, size: 16, color: Colors.white),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchField() {
    return Container(
      width: 200,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: TextField(
        onChanged: (val) => setState(() => searchQuery = val),
        style: const TextStyle(fontSize: 12),
        decoration: const InputDecoration(
          icon: Icon(Icons.search, size: 16, color: Colors.black45),
          hintText: 'Search employee...',
          hintStyle: TextStyle(fontSize: 12, color: Colors.black54),
          border: InputBorder.none,
          isDense: true,
        ),
      ),
    );
  }

  Widget _buildDropdownFilter({
    required String hint,
    required String value,
    required List<String> items,
    required IconData icon,
    required void Function(String?) onChanged,
    required double width,
  }) {
    return Container(
      width: width,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          isDense: true,
          icon: const Icon(Icons.arrow_drop_down, size: 16, color: Colors.black45),
          style: const TextStyle(fontSize: 12, color: Colors.black87),
          onChanged: onChanged,
          items: items.map<DropdownMenuItem<String>>((String value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icon, size: 14, color: Colors.black45),
                  const SizedBox(width: 8),
                  Text(value),
                ],
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  DataRow _buildAttendanceRow(String name, String initials, Color avatarColor, String date, String punchIn, String punchOut, String location, String status, Color statusColor) {
    return DataRow(
      cells: [
        DataCell(Row(
          children: [
            CircleAvatar(radius: 14, backgroundColor: avatarColor.withAlpha(30), child: Text(initials, style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: avatarColor))),
            const SizedBox(width: 8),
            Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        )),
        DataCell(Text(date, style: const TextStyle(color: Colors.black54))),
        DataCell(Text(punchIn, style: TextStyle(color: punchIn == '--:--' ? Colors.black26 : Colors.black87))),
        DataCell(Text(punchOut, style: TextStyle(color: punchOut == '--:--' ? Colors.black26 : Colors.black87))),
        DataCell(Text(location, style: const TextStyle(color: Colors.black54))),
        DataCell(Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(color: statusColor.withAlpha(20), borderRadius: BorderRadius.circular(4)),
          child: Text(status, style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: statusColor)),
        )),
      ],
    );
  }
}
