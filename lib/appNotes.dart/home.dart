import 'package:flutter/material.dart';
import 'package:sqflitecourse/appNotes.dart/editnotes.dart';
import 'package:sqflitecourse/sqldb/home%20test.dart';
import 'package:sqflitecourse/sqldb/sqldb.dart';

class HomeApp extends StatefulWidget {
  const HomeApp({super.key});

  @override
  State<HomeApp> createState() => _HomeState();
}

class _HomeState extends State<HomeApp> {
  Sqldb sqlDb = Sqldb();
  bool isLoding = true;
  List notes = [];
  Future readData() async {
    List<Map> response = await sqlDb.readData("SELECT * FROM notes");
    notes.addAll(response);
    isLoding = false;
    if (this.mounted) {
      setState(() {});
    }
  }

  @override
  void initState() {
    readData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home Page", selectionColor: Colors.black),
        backgroundColor: Colors.blue,
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
        onPressed: () {
          Navigator.of(context).pushNamed("addnotes");
        },
        child: Icon(Icons.add, color: Colors.black),
      ),
      body: isLoding == true
          ? Center(child: Text("is Loding..."))
          : Container(
              child: ListView(
                children: [
                  MaterialButton(
                    color: Colors.blue,
                    textColor: Colors.white,
                    onPressed: () async {
                      await sqlDb.mydeleteDatabase();
                    },
                    child: Text("delete database"),
                  ),
                  ListView.builder(
                    itemCount: notes.length,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (context, i) {
                      return Card(
                        child: ListTile(
                          title: Text("${notes[i]['note']}"),
                          leading: Text("${notes[i]['id']}"),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                "${notes[i]['color']}",
                                style: TextStyle(fontSize: 15),
                              ),
                              IconButton(
                                onPressed: () async {
                                  int response = await sqlDb.deleteData(
                                    "DELETE FROM notes WHERE id = ${notes[i]['id']}",
                                  );
                                  if (response > 0) {
                                    notes.removeWhere(
                                      (element) =>
                                          element["id"] == notes[i]["id"],
                                    );
                                    setState(() {});
                                  }
                                },
                                icon: Icon(
                                  Icons.delete,
                                  color: Colors.redAccent,
                                ),
                              ),
                              IconButton(
                                onPressed: () async {
                                  Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (context) => Editnotes(
                                        id: notes[i]["id"],
                                        title: notes[i]["title"],
                                        note: notes[i]["note"],
                                        color: notes[i]["color"],
                                      ),
                                    ),
                                  );
                                },
                                icon: Icon(Icons.edit, color: Colors.lightBlue),
                              ),
                            ],
                          ),

                          subtitle: Text("${notes[i]['title']}"),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
    );
  }
}
