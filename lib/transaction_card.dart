import 'package:flutter/material.dart';

class TransactionCard extends StatelessWidget {
  final List<Map<String, Object>> percentValueByWeekday;

  const TransactionCard(this.percentValueByWeekday, {super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 220,
      child: Card(
        margin: const EdgeInsets.only(top: 16),
        child: Center(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: percentValueByWeekday.map((item) {
                return Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '${((item['percent'] as double) * 100).toInt()}%',
                        style: const TextStyle(fontSize: 12),
                      ),
                      const SizedBox(height: 8),
                      RotatedBox(
                        quarterTurns: -1,
                        child: SizedBox(
                          width: 100,
                          child: LinearProgressIndicator(
                            color: Colors.purpleAccent,
                            value: item['percent'] as double,
                          ),
                        ),
                      ),
                      Text(item['weekday'].toString())
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ),
      ),
    );
  }
}
