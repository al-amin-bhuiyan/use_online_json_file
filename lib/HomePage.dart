import 'package:flutter/material.dart';
import 'person.dart';
import 'localService.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Person List"),
      ),
      body: FutureBuilder<List<person>>(
        future: localService().fetchData(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(
              child: Text(
                "Error: ${snapshot.error}",
                style: const TextStyle(color: Colors.red),
              ),
            );
          } else if (snapshot.hasData) {
            final persons = snapshot.data!;
            if (persons.isEmpty) {
              return const Center(child: Text("No data found"));
            }

            return ListView.separated(
              padding: const EdgeInsets.all(8),
              itemCount: persons.length,
              separatorBuilder: (context, index) =>
              const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final p = persons[index];
                return Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(10),
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        p.image,
                        width: 60,
                        height: 60,
                        fit: BoxFit.contain,
                      ),
                    ),
                    title: Text(
                      p.name,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    subtitle: Text(
                      "${p.age} years old • ${p.country}",
                      style: const TextStyle(fontSize: 14),
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 18),
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Clicked on ${p.name}')),
                      );
                    },
                  ),
                );
              },
            );
          }

          return const Center(child: Text("Something went wrong"));
        },
      ),
    );
  }
}
