import 'package:flutter/material.dart';

class ExpenseApprovalsPage extends StatelessWidget {
  const ExpenseApprovalsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Expense Approvals',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black87),
          ),
          const SizedBox(height: 24),
          
          LayoutBuilder(
            builder: (context, constraints) {
              final cardWidth = constraints.maxWidth;
              return Wrap(
                spacing: 24,
                runSpacing: 24,
                children: [

                  _buildMainBlueCard(cardWidth),
                  _buildQuickFiltersCard(cardWidth),
                ],
              );
            },
          ),
          const SizedBox(height: 32),
          
          // Table
          _buildExpenseTable(),
          const SizedBox(height: 32),
          
          LayoutBuilder(
            builder: (context, constraints) {
              final cardWidth = constraints.maxWidth;
              return Wrap(
                spacing: 24,
                runSpacing: 24,
                children: [

                  _buildExpenseBreakdownCard(cardWidth),
                  _buildComplianceCard(cardWidth),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildMainBlueCard(double width) {
    return Container(
      width: width,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF0F204C),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('PENDING REVIEW', style: TextStyle(color: Colors.white70, fontSize: 12, letterSpacing: 1.0)),
          const SizedBox(height: 8),
          const Text('₹1,42,850', style: TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.bold)),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(child: _buildMiniInnerCard('Pending Requests', '24')),
              const SizedBox(width: 16),
              Expanded(child: _buildMiniInnerCard('Grand Active', '08')),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMiniInnerCard(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(color: Colors.white.withAlpha(20), borderRadius: BorderRadius.circular(8)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(color: Colors.white70, fontSize: 10)),
          Text(value, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildQuickFiltersCard(double width) {
    return Container(
      width: width,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('QUICK FILTERS', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.black54)),
          const SizedBox(height: 16),
          _buildFilterRow('Travel Expenses', '16'),
          const Divider(),
          _buildFilterRow('Food & Logistics', '08'),
          const Divider(),
          _buildFilterRow('Other Reimbursements', '04'),
        ],
      ),
    );
  }

  Widget _buildFilterRow(String label, String count) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 14)),
          Container(
            padding: const EdgeInsets.all(6),
            decoration: const BoxDecoration(color: Color(0xFFEBEFF7), shape: BoxShape.circle),
            child: Text(count, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Color(0xFF0F204C))),
          ),
        ],
      ),
    );
  }

  Widget _buildExpenseTable() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 16,
              runSpacing: 16,
              children: [
                const Text('Recent Submissions', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    OutlinedButton(onPressed: () {}, child: const Text('Export CSV')),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0F204C)),
                      onPressed: () {},
                      child: const Text('Batch Approve', style: TextStyle(color: Colors.white)),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              headingTextStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Colors.black54),
              dataRowMaxHeight: 70,
              dataRowMinHeight: 60,
              columns: const [
                DataColumn(label: Text('EMPLOYEE')),
                DataColumn(label: Text('DATE')),
                DataColumn(label: Text('CATEGORY')),
                DataColumn(label: Text('AMOUNT')),
                DataColumn(label: Text('DESCRIPTION')),
                DataColumn(label: Text('RECEIPTS')),
                DataColumn(label: Text('ACTIONS')),
              ],
              rows: [
                _buildExpenseRow('Rahul Kapoor', 'Oct 24, 2023', 'Travel & Convey.', '₹ 4,500.00', 'Visit ticket via train', Colors.blue),
                _buildExpenseRow('Anjali Sharma', 'Oct 23, 2023', 'Accommodation', '₹ 12,000.00', 'Hotel stay for 2 nights', Colors.orange),
                _buildExpenseRow('Vikram Mehta', 'Oct 22, 2023', 'Food Meals', '₹ 1,150.00', 'Client lunch meeting', Colors.green),
              ],
            ),
          ),
          const Divider(height: 1),
          // Pagination stripped for brevity, just static footer
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text('Showing 1 to 3 of 24 pending items', style: TextStyle(fontSize: 12, color: Colors.black54)),
          )
        ],
      ),
    );
  }

  DataRow _buildExpenseRow(String name, String date, String category, String amount, String desc, Color badgeColor) {
    return DataRow(
      cells: [
        DataCell(Row(
          children: [
            CircleAvatar(backgroundColor: Colors.grey.shade200, child: Text(name[0], style: const TextStyle(color: Colors.black54))),
            const SizedBox(width: 8),
            Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        )),
        DataCell(Text(date, style: const TextStyle(color: Colors.black54))),
        DataCell(
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(color: badgeColor.withAlpha(30), borderRadius: BorderRadius.circular(8)),
            child: Text(category, style: TextStyle(fontSize: 10, color: badgeColor.withAlpha(200))),
          )
        ),
        DataCell(Text(amount, style: const TextStyle(fontWeight: FontWeight.bold))),
        DataCell(SizedBox(width: 150, child: Text(desc, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Colors.black54)))),
        DataCell(const Icon(Icons.receipt_long, color: Colors.black45)),
        DataCell(Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.teal, minimumSize: const Size(60, 30), padding: const EdgeInsets.symmetric(horizontal: 8)),
              onPressed: () {},
              child: const Text('Approve', style: TextStyle(color: Colors.white, fontSize: 10)),
            ),
            const SizedBox(width: 8),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red.shade50, elevation: 0, minimumSize: const Size(60, 30), padding: const EdgeInsets.symmetric(horizontal: 8)),
              onPressed: () {},
              child: Text('Reject', style: TextStyle(color: Colors.red.shade700, fontSize: 10)),
            ),
          ],
        )),
      ],
    );
  }

  Widget _buildExpenseBreakdownCard(double width) {
    return Container(
      width: width,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('EXPENSE BREAKDOWN', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.black54)),
          const SizedBox(height: 16),
          _buildBreakdownBar('Travel & Conveyance', 0.55, '55%', Colors.blue),
          const SizedBox(height: 12),
          _buildBreakdownBar('Lodging', 0.24, '24%', Colors.blue.shade800),
          const SizedBox(height: 12),
          _buildBreakdownBar('Others', 0.16, '16%', Colors.orange),
        ],
      ),
    );
  }

  Widget _buildBreakdownBar(String label, double fill, String percentage, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
            Text(percentage, style: const TextStyle(fontSize: 12)),
          ],
        ),
        const SizedBox(height: 4),
        LinearProgressIndicator(value: fill, backgroundColor: Colors.grey.shade200, color: color, minHeight: 6, borderRadius: BorderRadius.circular(3)),
      ],
    );
  }

  Widget _buildComplianceCard(double width) {
    return Container(
      width: width,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF6B3A13), // Brownish
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.warning_amber_rounded, color: Colors.white70),
              SizedBox(width: 8),
              Text('Policy Compliance Alert', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ],
          ),
          SizedBox(height: 12),
          Text(
            'Automated checks on receipts identify missing signatures in the last 2 claims. Review discrepancies.',
            style: TextStyle(color: Colors.white70, fontSize: 13, height: 1.4),
          ),
          SizedBox(height: 16),
          Text('REVIEW DISCREPANCIES', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.0)),
        ],
      ),
    );
  }
}
