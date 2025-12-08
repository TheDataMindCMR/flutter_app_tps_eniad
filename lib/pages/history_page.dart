import 'package:flutter/material.dart';
class Log {
  static List<String> actions = [];

  static void addAction(String action) {
    actions.add(action);
  }

  static void removeAction(int index) {
    actions.removeAt(index);
  }

  static void clear() {
    actions.clear();
  }
}


class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Historique des actions'),
        backgroundColor: Colors.teal,
      ),
      body: Log.actions.isEmpty
          ? const Center(child: Text("Aucune action enregistrée"))
          : ListView.builder(
              itemCount: Log.actions.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  child: ListTile(
                    title: Text(Log.actions[index]),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        setState(() {
                          Log.removeAction(index);
                        });
                      },
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.red,
        child: const Icon(Icons.delete_forever),
        onPressed: () {
          setState(() {
            Log.clear();
          });
        },
        tooltip: "Vider tout l'historique",
      ),
    );
  }
}
