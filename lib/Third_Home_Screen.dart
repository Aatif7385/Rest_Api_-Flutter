import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'Models/UserModel.dart';

class ThirdHomeScreen extends StatefulWidget {
  const ThirdHomeScreen({super.key});

  @override
  State<ThirdHomeScreen> createState() => _ThirdHomeScreenState();
}

class _ThirdHomeScreenState extends State<ThirdHomeScreen> {
  
  List<UserModel> userData = [];
  
  Future<List<UserModel>> getData ()async{
    final response = await http.get(Uri.parse("https://jsonplaceholder.typicode.com/users"));
    var data = jsonDecode(response.body.toString());

    if(response.statusCode == 200){
      for(Map i in data){
        userData.add(UserModel.fromJson(i));
      }
      return userData;
    }
    else{
      return userData;
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Api Data"),
      ),
      body: FutureBuilder(future: getData(), 
          builder: (context,AsyncSnapshot<List<UserModel>> snapshot) {
            return ListTile(
              title: ListView.builder(
                itemCount: userData.length,
                itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Card(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ReusableData(title: "Name", data: userData[index].name.toString()),
                        ReusableData(title: "Name", data: userData[index].address!.street.toString())
                      ],
                    ),
                  ),
                );
              },)
            );
          },)
    );
  }
}

class ReusableData extends StatelessWidget {
  String title , data;
  ReusableData({super.key,required this.title , required this.data});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(title),
        Text(data),
      ],
    );
  }
}
