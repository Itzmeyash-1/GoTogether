import 'package:flutter/material.dart';


class Chats extends StatelessWidget {
  const Chats({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Chats"),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.only(
          left: 24,
          right: 20
        ),
        child: Column(
          children: [
            SearchBar(
              hintText: "Search...",
            ),
            SizedBox(height: 20,),
            ListView.builder(
                itemCount: 5,
                shrinkWrap: true,

                itemBuilder:(context,index){
                  return Column(
                    children: [

                      ListTile(
                        leading: CircleAvatar(
                          radius: 24,
                          backgroundColor: Colors.lightBlue,

                          child: Icon(Icons.person_outline_sharp,color: Colors.green,),
                        ),
                        title: Text("User $index"),
                      ),
                      Divider(
                        thickness: 1,
                        height: 10,
                        color: Colors.grey.withOpacity(0.5),
                      ),
                    ],
                  );
                }
            ),

          ],
        ),
      ),
    );
  }
}
