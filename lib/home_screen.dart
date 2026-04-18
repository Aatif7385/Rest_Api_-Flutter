import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'Models/PostModel.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<PostModel> postdata = [];

  Future<List<PostModel>> getData() async {
    var response = await http.get(
      Uri.parse("https://jsonplaceholder.typicode.com/posts"),
    );
    var data = jsonDecode(response.body.toString());
    if (response.statusCode == 200) {
      for (Map i in data) {
        postdata.add(PostModel.fromJson(i as Map<String, dynamic>));
      }
      return postdata;
    } else {
      return postdata;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Api Data")),
      body: Column(
        children: [
          FutureBuilder(
              future: getData(),
              builder: (context, snapshot) {
                if(!snapshot.hasData){
                  return Text("Loading");
                }else{
                  return
                  Expanded(
                    child: ListView.builder(
                      itemCount: postdata.length,
                      itemBuilder: (context, index) {
                      return Card(
                        child:
                          Column(
                            children: [Text(postdata[index].id.toString()),
                              Text(postdata[index].title.toString()),
                              Text(postdata[index].body.toString())],
                          )
                      );
                    },),
                  );
                }
              },)
        ],
      ),
    );
  }
}
