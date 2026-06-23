import 'package:flutter/material.dart';
import 'package:dakinusa/services/database_service.dart';

class TripPage extends StatefulWidget {
  const TripPage({super.key});

  @override
  State<TripPage> createState() => _TripPageState();
}

class _TripPageState extends State<TripPage> {

  final TextEditingController mountainController =
      TextEditingController();

  final TextEditingController dateController =
      TextEditingController();

  final TextEditingController quotaController =
      TextEditingController();

  final TextEditingController costController =
      TextEditingController();

  List<Map<String, dynamic>> trips = [];

  @override
  void initState() {
    super.initState();
    loadTrips();
  }

  Future<void> loadTrips() async {

    final data =
        await DatabaseService.getTrips();

    setState(() {
      trips = data;
    });
  }

  Future<void> addTrip() async {

    await DatabaseService.insertTrip(
      mountainController.text,
      dateController.text,
      quotaController.text,
      costController.text,
    );

    mountainController.clear();
    dateController.clear();
    quotaController.clear();
    costController.clear();

    loadTrips();
  }

  Future<void> deleteTrip(int id) async {

    await DatabaseService.deleteTrip(id);

    loadTrips();
  }

  Future<void> editTrip(
  int id,
  String oldMountain,
  String oldDate,
  String oldQuota,
  String oldCost,
) async {

  final mountainController =
      TextEditingController(text: oldMountain);

  final dateController =
      TextEditingController(text: oldDate);

  final quotaController =
      TextEditingController(text: oldQuota);

  final costController =
      TextEditingController(text: oldCost);

  showDialog(
    context: context,
    builder: (_) {

      return AlertDialog(
        title: const Text("Edit Open Trip"),

        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              TextField(
                controller: mountainController,
                decoration: const InputDecoration(
                  labelText: "Nama Gunung",
                ),
              ),

              TextField(
                controller: dateController,
                decoration: const InputDecoration(
                  labelText: "Tanggal",
                ),
              ),

              TextField(
                controller: quotaController,
                decoration: const InputDecoration(
                  labelText: "Kuota",
                ),
              ),

              TextField(
                controller: costController,
                decoration: const InputDecoration(
                  labelText: "Biaya",
                ),
              ),
            ],
          ),
        ),

        actions: [

          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text("Batal"),
          ),

          ElevatedButton(
            onPressed: () async {

              await DatabaseService.updateTrip(
                id,
                mountainController.text,
                dateController.text,
                quotaController.text,
                costController.text,
              );

              Navigator.pop(context);

              loadTrips();
            },
            child: const Text("Simpan"),
          ),
        ],
      );
    },
  );
}

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Open Trip"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [

            TextField(
              controller: mountainController,
              decoration: const InputDecoration(
                labelText: "Nama Gunung",
              ),
            ),

            TextField(
              controller: dateController,
              decoration: const InputDecoration(
                labelText: "Tanggal Pendakian",
              ),
            ),

            TextField(
              controller: quotaController,
              decoration: const InputDecoration(
                labelText: "Kuota",
              ),
            ),

            TextField(
              controller: costController,
              decoration: const InputDecoration(
                labelText: "Biaya",
              ),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: addTrip,
              child: const Text(
                "Tambah Open Trip",
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: trips.length,
                itemBuilder: (context, index) {

                  final trip = trips[index];

                  return Card(
                    child: ListTile(
                      title: Text(
                        trip['mountain'],
                      ),

                      subtitle: Text(
                        "${trip['trip_date']}\n"
                        "Kuota : ${trip['quota']} Orang\n"
                        "Biaya : Rp${trip['cost']}",
                      ),

                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [

                          IconButton(
                            icon: const Icon(
                              Icons.edit,
                              color: Colors.orange,
                            ),
                            onPressed: () {

                              editTrip(
                                trip['id'],
                                trip['mountain'],
                                trip['trip_date'],
                                trip['quota'],
                                trip['cost'],
                              );
                            },
                          ),

                          IconButton(
                            icon: const Icon(
                              Icons.delete,
                              color: Colors.red,
                            ),
                            onPressed: () {

                              deleteTrip(
                                trip['id'],
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}