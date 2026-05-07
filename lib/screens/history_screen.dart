import 'package:flutter/material.dart';
import '../models/load_record.dart';
import '../services/storage_service.dart';
import '../lang/app_text.dart';

class HistoryScreen extends StatefulWidget {
  final String language;
  const HistoryScreen({super.key, required this.language});
  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}
class _HistoryScreenState extends State<HistoryScreen> {
  late Future<List<LoadRecord>> _historyFuture;

  @override
  void initState() {
    super.initState();
    _loadHistory();
  }

  void _loadHistory() {
    _historyFuture = StorageService.getRecords();
  }

  Future<void> _clearHistory() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF0D1B2A),
        title: Text(AppText.t('clear', widget.language), style: const TextStyle(color: Colors.white)),
        content: Text(
          widget.language == 'en' 
            ? 'Are you sure you want to delete all records?' 
            : 'ሁሉንም መረጃዎች መሰረዝ እርግጠኛ ነዎት?', 
          style: const TextStyle(color: Colors.white70)
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false), 
            child: Text(widget.language == 'en' ? 'CANCEL' : 'ተመለስ')
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(
              AppText.t('clear', widget.language).toUpperCase(), 
              style: const TextStyle(color: Colors.redAccent)
            ),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await StorageService.clearHistory();
      setState(() {
        _loadHistory();
      });
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppText.t('cleared', widget.language))),
      );
    }
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year} '
        '${date.hour}:${date.minute.toString().padLeft(2, '0')}';
  }

  Widget _buildHistoryCard(LoadRecord record) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF1B263B),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF415A77), width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                width: 6,
                color: const Color(0xFF00E5FF),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              record.applianceName.toUpperCase(),
                              style: const TextStyle(
                                color: Color(0xFF00E5FF),
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1.2,
                              ),
                            ),
                          ),
                          Text(
                            '\$${record.monthlyCost.toStringAsFixed(2)}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w900,
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _formatDate(record.createdAt),
                        style: const TextStyle(color: Colors.white38, fontSize: 12),
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 12),
                        child: Divider(color: Colors.white10, height: 1),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _miniInfo(AppText.t('power', widget.language).toUpperCase(), '${record.power.toStringAsFixed(0)}W'),
                          _miniInfo(AppText.t('daily_energy', widget.language).toUpperCase(), '${record.dailyEnergy.toStringAsFixed(2)}kWh'),
                          _miniInfo(AppText.t('monthly_energy', widget.language).toUpperCase(), '${record.monthlyEnergy.toStringAsFixed(1)}kWh'),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _miniInfo(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.white54, fontSize: 10, fontWeight: FontWeight.bold)),
        Text(value, style: const TextStyle(color: Colors.white, fontSize: 13, fontFamily: 'monospace')),
      ],
    );
  }

  Widget _emptyHistory() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.history_toggle_off, size: 80, color: Colors.white.withOpacity(0.1)),
          const SizedBox(height: 16),
          Text(
            AppText.t('empty', widget.language).toUpperCase(),
            style: const TextStyle(
              color: Colors.white24,
              letterSpacing: 2,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _historyList(List<LoadRecord> records) {
    return ListView.builder(
      padding: const EdgeInsets.all(20),
      itemCount: records.length,
      itemBuilder: (context, index) {
        return _buildHistoryCard(records[records.length - 1 - index]);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppText.t('history', widget.language).toUpperCase()),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_sweep_outlined),
            onPressed: _clearHistory,
          ),
        ],
      ),
      body: FutureBuilder<List<LoadRecord>>(
        future: _historyFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator(color: Color(0xFF00E5FF)));
          }
          final records = snapshot.data ?? [];
          if (records.isEmpty) return _emptyHistory();
          return _historyList(records);
        },
      ),
    );
  }
}