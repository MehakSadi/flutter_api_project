import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class PutPostApi extends StatefulWidget {
  const PutPostApi({super.key});

  @override
  State<PutPostApi> createState() => _PutPostApiState();
}

class _PutPostApiState extends State<PutPostApi> {
  String link = 'https://jsonplaceholder.typicode.com/posts';
  bool loading = false;
  String result = '';
  int statusCode = -1;

  void postMethod() async {
    setState(() {
      loading = true;
    });
    try {
      final response = await http.post(
        Uri.parse(link),
        body: jsonEncode({
          'title': 'This is new Post',
          'body': 'Here is a new Post body',
          'userId': 100,
        }),
        headers: {'Content-type': 'application/json; charset=UTF-8'},
      );
      result = response.body;
      statusCode = response.statusCode;
    } catch (e) {
      result = e.toString();
    } finally {
      setState(() {
        loading = false;
      });
    }
  }

  void puttMethod() async {
    setState(() {
      loading = true;
    });
    try {
      final response = await http.put(
        Uri.parse('$link/1'),
        body: jsonEncode({
          'id': 1,
          'title': 'this is updated title',
          'body': 'Here is a new updated body',
          'userId': 1,
        }),
        headers: {'Content-type': 'application/json; charset=UTF-8'},
      );
      result = response.body;
      statusCode = response.statusCode;
    } catch (e) {
      result = e.toString();
    } finally {
      setState(() {
        loading = false;
      });
    }
  }

  void patchMethod() async {
    setState(() {
      loading = true;
    });
    try {
      final response = await http.patch(
        Uri.parse('$link/1'),
        body: jsonEncode({'title': 'This is Updated body'}),
        headers: {'Content-type': 'application/json; charset=UTF-8'},
      );
      result = response.body;
      statusCode = response.statusCode;
    } catch (e) {
      result = e.toString();
    } finally {
      setState(() {
        loading = false;
      });
    }
  }

  void deleteMethod() async {
    setState(() {
      loading = true;
    });
    try {
      final response = await http.delete(Uri.parse('$link/1'));
      result = response.body;
      statusCode = response.statusCode;
    } catch (e) {
      result = e.toString();
    } finally {
      setState(() {
        loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text(
            'Post, Put, Patch & Delete Method',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
        ),
      ),

      body: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              ElevatedButton(onPressed: postMethod, child: Text('POST')),

              ElevatedButton(onPressed: puttMethod, child: Text('PUT')),
              ElevatedButton(onPressed: patchMethod, child: Text('Patch')),
              ElevatedButton(onPressed: deleteMethod, child: Text('Delete')),
            ],
          ),

          ListTile(
            title: Text(
              'Response',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(result),
            trailing: loading
                ? CircularProgressIndicator()
                : Text('status code : $statusCode'),
          ),
        ],
      ),
    );
  }
}
