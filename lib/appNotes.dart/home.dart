import 'package:flutter/material.dart';
import 'package:sqflitecourse/sqldb/sqldb.dart';

class HomeApp extends StatefulWidget {
  const HomeApp({super.key});

  @override
  State<HomeApp> createState() => _HomeState();
}

class _HomeState extends State<HomeApp> {
  Sqldb sqlDb = Sqldb();
  readData() async {
    List<Map> response = await sqlDb.readData("SELECT * FROM notes");
    return response;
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
      body: Container(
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
            FutureBuilder(
              future: readData(),
              builder:
                  (BuildContext context, AsyncSnapshot<List<Map>> snapshot) {
                    if (snapshot.hasData) {
                      return ListView.builder(
                        itemCount: snapshot.data!.length,
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemBuilder: (context, i) {
                          return Card(
                            child: ListTile(
                              title: Text("${snapshot.data![i]['note']}"),
                              leading: Text("${snapshot.data![i]['id']}"),
                              trailing: Text("${snapshot.data![i]['color']}"),
                              subtitle: Text("${snapshot.data![i]['title']}"),
                            ),
                          );
                        },
                      );
                    }
                    return Center(child: CircularProgressIndicator());
                  },
            ),
          ],
        ),
      ),
    );
  }
}
