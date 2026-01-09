class SqliNotModl {
  int? id;
  String title, body;

  SqliNotModl({this.id, required this.title, required this.body});

  factory SqliNotModl.fromMap(Map) =>
      SqliNotModl(id: Map['id'], title: Map['title'], body: Map['body']);

  Map<String, dynamic> toMap() => {'title': title, 'body': body};
}
