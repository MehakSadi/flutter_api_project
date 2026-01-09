import 'package:flutter/material.dart';

class ComplxJsonFutureBuildr extends StatefulWidget {
  const ComplxJsonFutureBuildr({super.key});

  @override
  State<ComplxJsonFutureBuildr> createState() => _ComplxJsonFutureBuildrState();
}

class _ComplxJsonFutureBuildrState extends State<ComplxJsonFutureBuildr> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text(
            'Building List With Complex Json Using FutureBuilder',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
          ),
        ),
      ),

      body: Column(children: [
          
        ],
      ),
    );
  }
}
