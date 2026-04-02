import 'package:flutter/material.dart';

class TravelReportsPage extends StatelessWidget {
  const TravelReportsPage({super.key});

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
          _buildReportsTable(),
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
              'Field Travel Reports',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black87),
            ),
            SizedBox(height: 4),
            Text(
              'Manage and review outstation travel requests and completed trip itineraries.',
              style: TextStyle(fontSize: 14, color: Colors.black54),
            ),
          ],
        ),
        ElevatedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.download, size: 18),
          label: const Text('Export Data'),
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
            _buildMetricCard('ACTIVE TRIPS', '34', null, cardWidth),
            _buildMetricCard('PENDING APPROVAL', '12', null, cardWidth),
            _buildMetricCard('COMPLETED (THIS MONTH)', '142', null, cardWidth),
            _buildMetricCard('ESTIMATED COST', '₹1.2L', null, cardWidth),
          ],
        );
      },
    );
  }

  Widget _buildMetricCard(String title, String value, String? subtitle, double width) {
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
          Text(title, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: Colors.black54, letterSpacing: 0.5)),
          const SizedBox(height: 8),
          Text(value, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF0F204C))),
        ],
      ),
    );
  }

  Widget _buildReportsTable() {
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
                DataColumn(label: Text('EMPLOYEE')),
                DataColumn(label: Text('DESTINATION')),
                DataColumn(label: Text('DURATION')),
                DataColumn(label: Text('PURPOSE')),
                DataColumn(label: Text('STATUS')),
                DataColumn(label: Text('ACTIONS')),
              ],
              rows: [
                _buildReportRow('Rohit Verma', 'Emp ID: 204', 'Jaipur -> Delhi', '12 Oct - 15 Oct', 'Client Meeting', 'Approved', Colors.green),
                _buildReportRow('Sanjay Gupta', 'Emp ID: 481', 'Mumbai -> Pune', '14 Oct - 15 Oct', 'Site Inspection', 'Pending', Colors.orange),
                _buildReportRow('Neha Singh', 'Emp ID: 193', 'Delhi -> Agra', '10 Oct - 11 Oct', 'Dealer Visit', 'Completed', Colors.blue),
                _buildReportRow('Karan Patel', 'Emp ID: 855', 'Ahmedabad -> Surat', '18 Oct - 20 Oct', 'Quarterly Sync', 'Rejected', Colors.red),
              ],
            ),
          ),
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Showing 1 to 4 of 34 Active Reports', style: TextStyle(fontSize: 12, color: Colors.black54)),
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

  DataRow _buildReportRow(String name, String empId, String destination, String duration, String purpose, String status, Color statusColor) {
    return DataRow(
      cells: [
        DataCell(Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
            Text(empId, style: const TextStyle(fontSize: 12, color: Colors.black54)),
          ],
        )),
        DataCell(Text(destination, style: const TextStyle(fontWeight: FontWeight.w500))),
        DataCell(Text(duration, style: const TextStyle(fontSize: 13))),
        DataCell(Text(purpose, style: const TextStyle(fontSize: 13))),
        DataCell(
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: statusColor.withAlpha(30),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              status.toUpperCase(),
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: statusColor,
              ),
            ),
          ),
        ),
        DataCell(
          Row(
            children: [
              IconButton(icon: const Icon(Icons.remove_red_eye, color: Colors.blue, size: 18), onPressed: () {}),
              if (status == 'Pending')
                IconButton(icon: const Icon(Icons.check_circle, color: Colors.green, size: 18), onPressed: () {}),
            ],
          ),
        ),
      ],
    );
  }
}
