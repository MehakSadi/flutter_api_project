import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_api_project/model/json_ctm_modl.dart';
import 'package:http/http.dart' as http;

class JsonCustomModle extends StatefulWidget {
  const JsonCustomModle({super.key});

  @override
  State<JsonCustomModle> createState() => _JsonCustomModleState();
}

class _JsonCustomModleState extends State<JsonCustomModle> {
  List<Photos> photosList = [];
  Future<List<Photos>> getPhotos() async {
    final response = await http.get(
      Uri.parse('https://jsonplaceholder.typicode.com/photos'),
    );
    var data = jsonDecode(response.body.toString());
    if (response.statusCode == 200) {
      for (var i in data) {
        Photos photos = Photos(title: i['title'], url: i['url'], id: i['id']);
        photosList.add(photos);
      }
      return photosList;
    } else {
      return photosList;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: FutureBuilder(
              future: getPhotos(),
              builder: (context, AsyncSnapshot<List<Photos>> snapshot) {
                return ListView.builder(
                  itemCount: photosList.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      leading: CircleAvatar(
                        backgroundImage: NetworkImage(
                          snapshot.data![index].url.toString(),
                        ),
                      ),
                      subtitle: Text(snapshot.data![index].title.toString()),
                      title: Text('Notes id:${snapshot.data![index].id}'),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
