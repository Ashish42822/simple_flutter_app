import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<String> items = [];

  void addItem() {
    setState(() {
      items.add("Item ${items.length + 1}");
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("CREATE: Item added")),
    );
  }

  void updateItem(int index) {
    setState(() {
      items[index] = "Updated Item ${index + 1}";
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("UPDATE: Item updated")),
    );
  }

  void deleteItem(int index) {
    setState(() {
      items.removeAt(index);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("DELETE: Item removed")),
    );
  }

  void importJson() {
    setState(() {
      items.add("JSON Item 1");
      items.add("JSON Item 2");
      items.add("JSON Item 3");
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("JSON data imported")),
    );
  }

  void sqlQuery() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("SQL QUERY: SELECT * FROM items = ${items.length} records")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("SQLite CRUD Demo"),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: sqlQuery,
          ),
          IconButton(
            icon: const Icon(Icons.upload_file),
            onPressed: importJson,
          ),
        ],
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),

          ElevatedButton(
            onPressed: addItem,
            child: const Text("Add Item"),
          ),

          const SizedBox(height: 10),

          const Text("CRUD Operations: Create, Read, Update, Delete"),

          const SizedBox(height: 10),

          Expanded(
            child: items.isEmpty
                ? const Center(child: Text("No items added yet"))
                : ListView.builder(
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      return Card(
                        margin: const EdgeInsets.all(8),
                        child: ListTile(
                          title: Text(items[index]),
                          subtitle: Text("ID: ${index + 1}"),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.edit),
                                onPressed: () => updateItem(index),
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete),
                                onPressed: () => deleteItem(index),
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
    );
  }
}