import 'package:flutter/material.dart';
import 'package:transactionapp/transaction_card.dart';
import 'package:transactionapp/transactions.dart';

class Home extends StatelessWidget {
  final List<Map<String, dynamic>> transactions;

  final List<Map<String, Object>> percentValueByWeekday;

  const Home(this.transactions, this.percentValueByWeekday, {super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: Container(
              padding: const EdgeInsets.all(8),
              margin: const EdgeInsets.all(16),
              child: TransactionCard(percentValueByWeekday)),
        ),
        Transactions(transactions)
      ],
    );
  }
}
