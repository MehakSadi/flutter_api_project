import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_api_project/model/post_modle.dart';
import 'package:http/http.dart' as http;

class JsonMdlHomeScreen extends StatefulWidget {
  const JsonMdlHomeScreen({super.key});

  @override
  State<JsonMdlHomeScreen> createState() => _JsonMdlHomeScreenState();
}

class _JsonMdlHomeScreenState extends State<JsonMdlHomeScreen> {
  Future<List<PostModel>> getPostApi() async {
    List<PostModel> postList = [];

    final response = await http.get(
      Uri.parse('https://jsonplaceholder.typicode.com/posts'),
    );

    if (response.statusCode == 200) {
      var data = jsonDecode(response.body.toString());

      for (var i in data) {
        postList.add(PostModel.fromJson(i));
      }
    }
    return postList;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Center(
          child: Text(
            'JSON API List (Future Builder)',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
      ),

      body: FutureBuilder(
        future: getPostApi(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          return ListView.builder(
            itemCount: snapshot.data!.length,
            itemBuilder: (context, index) {
              return Card(
                child: ListTile(
                  title: Text(snapshot.data![index].title.toString()),
                  subtitle: Text(snapshot.data![index].body.toString()),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
