import 'package:flutter/material.dart';
import 'package:transactionapp/home.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  var _bottomSheetIsOpen = false;
  final List<Map<String, dynamic>> transactions = [];
  var totalValueOnWeekend = 0;
  final percentValueByWeekday = [
    {"weekday": "seg", "percent": 0.0, "value": 0},
    {"weekday": "ter", "percent": 0.0, "value": 0},
    {"weekday": "qua", "percent": 0.0, "value": 0},
    {"weekday": "qui", "percent": 0.0, "value": 0},
    {"weekday": "sex", "percent": 0.0, "value": 0},
    {"weekday": "sab", "percent": 0.0, "value": 0},
    {"weekday": "dom", "percent": 0.0, "value": 0},
  ];

  final TextEditingController _transactionReasonController =
      TextEditingController();
  final TextEditingController _transactionValueController =
      TextEditingController();
  final TextEditingController _transactionDateController =
      TextEditingController();

  void _toggleBottomSheet() {
    setState(() {
      _bottomSheetIsOpen = !_bottomSheetIsOpen;
    });
  }

  String getWeekday(int indexOfWeekday) {
    switch (indexOfWeekday) {
      case 1:
        return "seg";
      case 2:
        return "ter";
      case 3:
        return "qua";
      case 4:
        return "qui";
      case 5:
        return "sex";
      case 6:
        return "sab";
      case 7:
        return "dom";
      default:
        return "Índice inválido";
    }
  }

  void addTransaction(String text, int value, DateTime date) {
    final weekday = getWeekday(date.weekday);
    print(weekday);
    setState(() {
      transactions.add({"reason": text, "value": value, "date": date});
      totalValueOnWeekend += value;
      percentValueByWeekday.forEach((item) {
        if ((item['percent'] as double) > 0.0) {
          item['percent'] = (item['value'] as int) / totalValueOnWeekend;
        }

        if (item['weekday'] == weekday) {
          item['value'] = (item['value'] as int) + value;
          item['percent'] = (item['value'] as int) / totalValueOnWeekend;
        }
      });
    });
  }

  Future<void> _pickDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() {
        _transactionDateController.text =
            "${picked.day}/${picked.month}/${picked.year}";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        theme: ThemeData.dark(),
        home: Scaffold(
            appBar: AppBar(
              title: const Text(
                'Transaction Manager',
                style: TextStyle(
                  color: Colors.white,
                  fontFamily: 'Arial',
                  fontWeight: FontWeight.bold,
                ),
              ),
              centerTitle: true,
              backgroundColor: Colors.deepPurpleAccent,
            ),
            floatingActionButton: FloatingActionButton(
              onPressed: _toggleBottomSheet,
              child: const Icon(Icons.add),
            ),
            floatingActionButtonLocation:
                FloatingActionButtonLocation.centerFloat,
            bottomSheet: _bottomSheetIsOpen
                ? Container(
                    color: Colors.black26,
                    height: 330,
                    width: double.infinity,
                    padding: const EdgeInsets.all(32),
                    child: Column(children: [
                      Container(
                        margin: const EdgeInsets.only(top: 10),
                        child: TextFormField(
                          controller: _transactionReasonController,
                          decoration: const InputDecoration(
                            labelText: "Motivo",
                            suffixIcon: Icon(Icons.edit, size: 20),
                          ),
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.only(top: 10),
                        width: double.infinity,
                        child: TextFormField(
                          controller: _transactionValueController,
                          keyboardType: const TextInputType.numberWithOptions(),
                          decoration: const InputDecoration(
                            labelText: "Valor",
                            suffixIcon: Icon(Icons.payment, size: 20),
                          ),
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.only(top: 10),
                        width: double.infinity,
                        child: TextFormField(
                          controller: _transactionDateController,
                          decoration: const InputDecoration(
                            labelText: "Data",
                            suffixIcon: Icon(Icons.calendar_today, size: 20),
                          ),
                          onTap: () => _pickDate(context),
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.only(top: 20),
                        width: double.infinity,
                        child: ElevatedButton(
                            onPressed: () {
                              final dateParts =
                                  _transactionDateController.text.split('/');
                              final date = DateTime(
                                int.parse(dateParts[2]),
                                int.parse(dateParts[1]),
                                int.parse(dateParts[0]),
                              );
                              addTransaction(
                                  _transactionReasonController.text,
                                  int.parse(_transactionValueController.text),
                                  date);
                            },
                            child: const Text('Adicionar Transação')),
                      )
                    ]),
                  )
                : null,
            body: Home(transactions, percentValueByWeekday)));
  }
}
