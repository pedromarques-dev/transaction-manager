import 'package:flutter/material.dart';

class Transactions extends StatefulWidget {
  final List<Map<String, dynamic>> transactions;

  Transactions(this.transactions, {super.key});

  @override
  State<Transactions> createState() => _TransactionsState();
}

class _TransactionsState extends State<Transactions> {
  void removeTransaction(int index) {
    setState(() {
      widget.transactions.removeAt(index);
    });
  }

  String formatDate(dynamic date) {
    if (date is DateTime) {
      return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
    }
    return '';
  }

  @override
  Widget build(BuildContext context) {
    return widget.transactions.isNotEmpty
        ? Expanded(
            child: ListView(
              children: widget.transactions.asMap().entries.map((entry) {
                final index = entry.key;
                final t = entry.value;

                return Card(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              t['reason'] ?? '',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              'R\$ ${(t['value'] as num).toStringAsFixed(2)}',
                              style: const TextStyle(
                                fontSize: 16,
                                color: Colors.greenAccent,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 5),
                        if (t['date'] != null)
                          Text(
                            formatDate(t['date']),
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                          ),
                        Align(
                          alignment: Alignment.centerRight,
                          child: IconButton(
                            icon: const Icon(Icons.close),
                            onPressed: () => removeTransaction(index),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          )
        : const Center(
            child: Text(
              'Não tem transações ainda',
              style: TextStyle(fontSize: 16),
            ),
          );
  }
}
