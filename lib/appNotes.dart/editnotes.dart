import 'package:flutter/material.dart';
import 'package:sqflitecourse/appnotes.dart/home.dart';
import 'package:sqflitecourse/sqldb/sqldb.dart';

class Editnotes extends StatefulWidget {
  final id;
  final title;
  final note;
  final color;
  const Editnotes({super.key, this.id, this.title, this.note, this.color});

  @override
  State<Editnotes> createState() => _EditnotesState();
}

class _EditnotesState extends State<Editnotes> {
  Sqldb sqldb = Sqldb();
  GlobalKey<FormState> formstate = GlobalKey();
  TextEditingController note = TextEditingController();
  TextEditingController title = TextEditingController();
  TextEditingController color = TextEditingController();
  @override
  void initState() {
    title.text = widget.title;
    note.text = widget.note;
    color.text = widget.color;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Edit notes")),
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
                      int response = await sqldb.updateData('''
                      UPDATE notes SET 
                      title = "${title.text}" , 
                      note = "${note.text}" , 
                      color = "${color.text}"
                      WHERE id = ${widget.id}
                      ''');

                      if (response > 0) {
                        Navigator.of(context).pushAndRemoveUntil(
                          MaterialPageRoute(builder: (context) => HomeApp()),
                          (route) => false,
                        );
                      }
                    },
                    child: Text("Edit Note"),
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
