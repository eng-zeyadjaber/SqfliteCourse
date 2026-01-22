import 'package:flutter/material.dart';
import 'package:sqflitecourse/appnotes.dart/home.dart';
import 'package:sqflitecourse/sqldb/sqldb.dart';

class Addnotes extends StatefulWidget {
  const Addnotes({super.key});

  @override
  State<Addnotes> createState() => _AddnotesState();
}

class _AddnotesState extends State<Addnotes> {
  Sqldb sqldb = Sqldb();
  GlobalKey<FormState> formstate = GlobalKey();
  TextEditingController note = TextEditingController();
  TextEditingController title = TextEditingController();
  TextEditingController color = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add notes")),
      body: Container(
        padding: EdgeInsets.all(10),
        child: ListView(
          children: [
            Form(
              key: formstate,
              child: Column(
                children: [
                  TextFormField(
                    controller: note,
                    decoration: InputDecoration(hintText: "clup"),
                  ),
                  TextFormField(
                    controller: title,
                    decoration: InputDecoration(hintText: "description"),
                  ),
                  TextFormField(
                    controller: color,
                    decoration: InputDecoration(hintText: "color"),
                  ),
                  Container(height: 30),
                  MaterialButton(
                    color: Colors.blue,
                    textColor: Colors.white,
                    onPressed: () async {
                      int response = await sqldb.insertData('''
                      INSERT INTO notes (note, title, color)
                      VALUES ("${note.text}", "${title.text}", "${color.text}")
                      ''');

                      if (response > 0) {
                        Navigator.of(context).pushAndRemoveUntil(
                          MaterialPageRoute(builder: (context) => HomeApp()),
                          (route) => false,
                        );
                      }
                    },
                    child: Text("Add Note"),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
