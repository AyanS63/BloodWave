import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class DetailsScreen extends StatelessWidget {
  final String collectionName;
  final String title;

  const DetailsScreen({
    super.key,
    required this.collectionName,
    required this.title,
  });

  String capitalize(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Color.fromARGB(255, 255, 17, 0)),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection(collectionName)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text("No records found."));
          }

          final docs = snapshot.data!.docs;

          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (context, index) {
              final data = docs[index].data() as Map<String, dynamic>;

              // ✅ Decide whether to use name or orgName
              String displayName = '';
              if (collectionName.toLowerCase().contains("hospital") ||
                  collectionName.toLowerCase().contains("bloodbank")) {
                displayName = data['organizationName'] ?? "No Name";
              } else {
                displayName = data['name'] ?? "No Name";
              }

              // ✅ Capitalize
              displayName = capitalize(displayName);

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 3,
                child: ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: Color.fromARGB(255, 255, 0, 0),
                    child: Icon(Icons.person, color: Colors.white),
                  ),
                  title: Text(
                    displayName,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (data['email'] != null) Text("📧 ${data['email']}"),
                      if (data['contact'] != null)
                        Text("📞 ${data['contact']}"),
                      if (data['city'] != null) Text("📍 ${data['city']}"),
                      if (data['status'] != null)
                        Text("✅ Status: ${data['status']}"),
                    ],
                  ),
                  isThreeLine: true,
                ),
              );
            },
          );
        },
      ),
    );
  }
}
