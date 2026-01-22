import 'package:flutter/material.dart';
import 'package:sqflitecourse/sqldb/sqldb.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  Sqldb sqldb = Sqldb();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home")),
      body: Container(
        child: Column(
          children: [
            Center(
              child: MaterialButton(
                color: Colors.blue,
                textColor: Colors.white,
                onPressed: () async {
                  int response = await sqldb.insertData(
                    "INSERT INTO 'notes' ('note') VALUES ('note three')",
                  );
                  print(response);
                },
                child: Text("Insert Data"),
              ),
            ),
            Center(
              child: MaterialButton(
                color: Colors.blue,
                textColor: Colors.white,
                onPressed: () async {
                  List<Map> response = await sqldb.readData(
                    "SELECT * FROM 'notes'",
                  );
                  print("$response");
                },
                child: Text("Reade Data"),
              ),
            ),
            Center(
              child: MaterialButton(
                color: Colors.blue,
                textColor: Colors.white,
                onPressed: () async {
                  int response = await sqldb.deleteData(
                    "DELETE FROM 'notes' WHERE id = 1",
                  );
                  print("$response");
                },
                child: Text("Delete Data"),
              ),
            ),
            Center(
              child: MaterialButton(
                color: Colors.blue,
                textColor: Colors.white,
                onPressed: () async {
                  int response = await sqldb.updateData(
                    "UPDATE 'notes' SET 'note' = 'note tow' WHERE id = 2 ",
                  );
                  print("$response");
                },
                child: Text("Update Data"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
