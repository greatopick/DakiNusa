import 'package:flutter/material.dart';
import 'package:dakinusa/services/database_service.dart';

class MountainPage extends StatefulWidget {
  const MountainPage({super.key});

  @override
  State<MountainPage> createState() => _MountainPageState();
}

class _MountainPageState extends State<MountainPage> {

  final TextEditingController nameController =
      TextEditingController();

  final TextEditingController locationController =
      TextEditingController();

  final TextEditingController heightController =
      TextEditingController();

  List<Map<String, dynamic>> mountains = [];

  @override
  void initState() {
    super.initState();
    loadMountains();
  }

  Future<void> loadMountains() async {
    final data = await DatabaseService.getMountains();

    setState(() {
      mountains = data;
    });
  }

  Future<void> addMountain() async {

    if (nameController.text.isEmpty ||
        locationController.text.isEmpty ||
        heightController.text.isEmpty) {
      return;
    }

    await DatabaseService.insertMountain(
      nameController.text,
      locationController.text,
      heightController.text,
    );

    nameController.clear();
    locationController.clear();
    heightController.clear();

    loadMountains();
  }

  Future<void> deleteMountain(int id) async {
    await DatabaseService.deleteMountain(id);
    loadMountains();
  }

  Future<void> editMountain(
  int id,
  String oldName,
  String oldLocation,
  String oldHeight,
) async {

  final nameEditController =
      TextEditingController(text: oldName);

  final locationEditController =
      TextEditingController(text: oldLocation);

  final heightEditController =
      TextEditingController(text: oldHeight);

  showDialog(
    context: context,
    builder: (_) {

      return AlertDialog(
        title: const Text("Edit Gunung"),

        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              TextField(
                controller: nameEditController,
                decoration: const InputDecoration(
                  labelText: "Nama Gunung",
                ),
              ),

              TextField(
                controller: locationEditController,
                decoration: const InputDecoration(
                  labelText: "Lokasi",
                ),
              ),

              TextField(
                controller: heightEditController,
                decoration: const InputDecoration(
                  labelText: "Ketinggian",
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

              await DatabaseService.updateMountain(
                id,
                nameEditController.text,
                locationEditController.text,
                heightEditController.text,
              );

              Navigator.pop(context);

              loadMountains();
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
        title: const Text("Data Gunung"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [

            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: "Nama Gunung",
              ),
            ),

            TextField(
              controller: locationController,
              decoration: const InputDecoration(
                labelText: "Lokasi",
              ),
            ),

            TextField(
              controller: heightController,
              decoration: const InputDecoration(
                labelText: "Ketinggian",
              ),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: addMountain,
              child: const Text("Tambah Gunung"),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: mountains.length,
                itemBuilder: (context, index) {

                  final mountain = mountains[index];

                  return Card(
                    child: ListTile(
                      title: Text(
                        mountain['name'],
                      ),
                      subtitle: Text(
                        "${mountain['location']} - ${mountain['height']} mdpl",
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

                              editMountain(
                                mountain['id'],
                                mountain['name'],
                                mountain['location'],
                                mountain['height'],
                              );
                            },
                          ),

                          IconButton(
                            icon: const Icon(
                              Icons.delete,
                              color: Colors.red,
                            ),
                            onPressed: () {

                              deleteMountain(
                                mountain['id'],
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