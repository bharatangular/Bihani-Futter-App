import 'package:flutter/material.dart';

import 'package:geolocator/geolocator.dart';

class DealerVisitsPage extends StatefulWidget {
  const DealerVisitsPage({super.key});

  @override
  State<DealerVisitsPage> createState() => _DealerVisitsPageState();
}

class _DealerVisitsPageState extends State<DealerVisitsPage> {


  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(),
          const SizedBox(height: 24),
          _buildMetricsRow(),
          const SizedBox(height: 32),
          _buildVisitsTable(),
          const SizedBox(height: 32),
          _buildSelectedVisitDetail(),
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
            Text('Dealer Visit Reports', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black87)),
            SizedBox(height: 4),
            Text('Real-time field activity and dealer interaction insights.', style: TextStyle(fontSize: 14, color: Colors.black54)),
          ],
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextButton.icon(onPressed: () {}, icon: const Icon(Icons.filter_list, size: 18), label: const Text('Filter')),
            const SizedBox(width: 8),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0F204C), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
              onPressed: () {},
              child: const Text('Export Data', style: TextStyle(color: Colors.white)),
            ),
          ],
        )
      ],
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
            _buildMetricCard('TOTAL VISITS', '1,284', '+12%', Colors.green, cardWidth),
            _buildMetricCard('ACTIVE DEALERS', '412', '+5%', Colors.green, cardWidth),
            _buildMetricCard('UNUSED BUDGET', '892', '-2%', Colors.red, cardWidth),
            _buildMetricCard('LEAD CONVERSION', '68%', '+14%', Colors.green, cardWidth),
          ],
        );
      },
    );
  }

  Widget _buildMetricCard(String title, String value, String percent, Color percentColor, double width) {
    return Container(
      width: width,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey.shade200)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: Colors.black54, letterSpacing: 0.5)),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(value, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF0F204C))),
              const SizedBox(width: 8),
              Padding(
                padding: const EdgeInsets.only(bottom: 4.0),
                child: Text(percent, style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: percentColor)),
              )
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildVisitsTable() {
    return Container(
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey.shade200)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text('Recent Visit Summaries', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              headingTextStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Colors.black54, letterSpacing: 0.5),
              columns: const [
                DataColumn(label: Text('DATE')),
                DataColumn(label: Text('REP NAME')),
                DataColumn(label: Text('DEALER NAME')),
                DataColumn(label: Text('VISIT TYPE')),
                DataColumn(label: Text('STATUS')),
                DataColumn(label: Text('ACTIONS')),
              ],
              rows: [
                _buildVisitRow('Oct 24, 2023', 'RK', 'Rahul Kumar', 'Apex Motors Pvt Ltd', 'Meeting', Colors.blue, 'COMPLETED', Colors.green),
                _buildVisitRow('Oct 23, 2023', 'SS', 'Sunita Singh', 'Standard Hardware', 'Discussion', Colors.orange, 'PENDING', Colors.orange),
                _buildVisitRow('Oct 22, 2023', 'AM', 'Amit Mishra', 'City Builders', 'Product Demo', Colors.purple, 'COMPLETED', Colors.green),
              ],
            ),
          ),
        ],
      ),
    );
  }

  DataRow _buildVisitRow(String date, String repInitials, String repName, String dealer, String type, Color typeColor, String status, Color statusColor) {
    return DataRow(
      cells: [
        DataCell(Text(date, style: const TextStyle(color: Colors.black54))),
        DataCell(Row(
          children: [
            CircleAvatar(radius: 12, backgroundColor: Colors.blue.shade100, child: Text(repInitials, style: const TextStyle(fontSize: 10, color: Colors.blue))),
            const SizedBox(width: 8),
            Text(repName, style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        )),
        DataCell(Text(dealer)),
        DataCell(
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(color: typeColor.withAlpha(20), borderRadius: BorderRadius.circular(4)),
            child: Text(type.toUpperCase(), style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: typeColor)),
          )
        ),
        DataCell(Row(
          children: [
            Icon(Icons.circle, size: 8, color: statusColor),
            const SizedBox(width: 6),
            Text(status, style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: statusColor)),
          ],
        )),
        DataCell(const Text('VIEW DETAILS', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.blue))),
      ],
    );
  }

  Widget _buildSelectedVisitDetail() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 850; // Threshold for stacking panels
        final panelWidth = isMobile ? constraints.maxWidth : (constraints.maxWidth - 24) * 0.6;
        final summaryWidth = isMobile ? constraints.maxWidth : (constraints.maxWidth - 24) * 0.35;
        
        return Wrap(
          spacing: 24,
          runSpacing: 24,
          crossAxisAlignment: WrapCrossAlignment.start,
          children: [
            _buildVisitNotesPanel(panelWidth),
            _buildOrderBreakdownPanel(isMobile ? constraints.maxWidth : 300),
          ],
        );
      },
    );
  }

  Widget _buildVisitNotesPanel(double width) {
    return Container(
      width: width,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.grey.shade200)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('SELECTED VISIT DETAIL', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.0, color: Colors.black45)),
              Icon(Icons.close, size: 16, color: Colors.grey.shade400),
            ],
          ),
          const SizedBox(height: 12),
          const Text('Apex Motors Pvt Ltd', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          const Text('Reported by Rahul Kumar on 24th Oct 2023, 11:45 AM', style: TextStyle(fontSize: 12, color: Colors.black54)),
          const SizedBox(height: 24),
          
          const Text('Executive Summary & Discussion', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Color(0xFF0F204C))),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: const Color(0xFFF8F9FC), borderRadius: BorderRadius.circular(8)),
            child: const Text(
              '"Met with Mr. Sharma, the owner. They are seeing a surge in demand for the new industrial line but expressed concerns regarding the lead time of 15 days. Discussed the possibility of dedicated warehousing. Overall brand loyalty is looking positive (7/10). Need follow up scheduled for pricing review on the 2nd of Nov."',
              style: TextStyle(fontSize: 12, color: Colors.black87, height: 1.5),
            ),
          ),
          const SizedBox(height: 24),
          
          const Text('Site Visit Documentation', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Color(0xFF0F204C))),
          const SizedBox(height: 8),
          Row(
            children: [
              _buildDocThumbnail(Icons.image_outlined, Colors.grey.shade200),
              const SizedBox(width: 8),
              _buildDocThumbnail(Icons.picture_as_pdf_outlined, Colors.orange.shade50),
              const SizedBox(width: 8),
              _buildDocThumbnail(Icons.insert_drive_file_outlined, Colors.teal.shade50),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDocThumbnail(IconData icon, Color bgColor) {
    return Container(
      width: 60,
      height: 60,
      decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(8)),
      child: Center(child: Icon(icon, color: Colors.black45)),
    );
  }

  Widget _buildOrderBreakdownPanel(double width) {
    return Container(
      width: width,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(color: const Color(0xFFF8F9FC), borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Order Breakdown', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          _buildProgressBarRow('Pipes & Fittings', '₹ 4,20,000', 0.6),
          _buildProgressBarRow('Sanitaryware', '₹ 3,50,000', 0.4),
          _buildProgressBarRow('Paint', '₹ 52,000', 0.1),
          const SizedBox(height: 24),
          const Divider(),
          const SizedBox(height: 8),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('TOTAL ORDER', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.black54)),
              Text('₹ 8,22,000', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF0F204C))),
            ],
          ),
          const SizedBox(height: 32),
          Center(
            child: Column(
              children: [
                Icon(Icons.location_on, size: 40, color: Colors.orange.shade300),
                const SizedBox(height: 8),
                const Text('Vikas Marg, Delhi', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
              ],
            ),
          )
        ],
      ),
    );
  }



  Widget _buildProgressBarRow(String label, String value, double progress) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: const TextStyle(fontSize: 12)),
              Text(value, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 6),
          LinearProgressIndicator(value: progress, backgroundColor: Colors.grey.shade300, color: const Color(0xFF0F204C), minHeight: 4),
        ],
      ),
    );
  }
}
