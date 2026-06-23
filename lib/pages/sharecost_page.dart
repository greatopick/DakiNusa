import 'package:flutter/material.dart';

class ShareCostPage extends StatefulWidget {
  const ShareCostPage({super.key});

  @override
  State<ShareCostPage> createState() =>
      _ShareCostPageState();
}

class _ShareCostPageState
    extends State<ShareCostPage> {

  final TextEditingController totalController =
      TextEditingController();

  final TextEditingController participantController =
      TextEditingController();

  double result = 0;

  void calculateCost() {

    double total =
        double.tryParse(totalController.text) ?? 0;

    double participant =
        double.tryParse(
              participantController.text,
            ) ??
            0;

    if (participant > 0) {

      setState(() {

        result = total / participant;

      });
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Share Cost"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            TextField(
              controller: totalController,
              keyboardType:
                  TextInputType.number,
              decoration:
                  const InputDecoration(
                labelText:
                    "Total Biaya Trip",
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller:
                  participantController,
              keyboardType:
                  TextInputType.number,
              decoration:
                  const InputDecoration(
                labelText:
                    "Jumlah Peserta",
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: calculateCost,
              child: const Text(
                "Hitung",
              ),
            ),

            const SizedBox(height: 30),

            Card(
              elevation: 5,
              child: Padding(
                padding:
                    const EdgeInsets.all(20),
                child: Column(
                  children: [

                    const Text(
                      "Biaya per Orang",
                      style: TextStyle(
                        fontSize: 18,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      "Rp ${result.toStringAsFixed(0)}",
                      style:
                          const TextStyle(
                        fontSize: 28,
                        fontWeight:
                            FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}