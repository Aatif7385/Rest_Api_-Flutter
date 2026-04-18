import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class FourthScreen extends StatefulWidget {
  const FourthScreen({super.key});

  @override
  State<FourthScreen> createState() => _FourthScreenState();
}

class _FourthScreenState extends State<FourthScreen> {
  var data;

  Future<void> getData() async {
    final response = await http.get(
      Uri.parse('https://jsonplaceholder.typicode.com/users'),
    );
    if (response.statusCode == 200) {
      data = jsonDecode(response.body.toString());
    } else {
      return print("Error");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Api Without Model ")),
      body: Column(
        children: [
          Expanded(
            child: FutureBuilder(
              future: getData(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return CircularProgressIndicator();
                } else {
                  return ListView.builder(
                    itemCount: data.length,
                    itemBuilder: (context, index) {
                      return Card(child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                        ReusableList(title: "Name", name: data[index]["name"].toString())
                      ]));
                    },
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}

class ReusableList extends StatelessWidget {
  String name, title;

  ReusableList({super.key, required this.title, required this.name});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [Text(title), Text(name)],
      ),
    );
  }
}
