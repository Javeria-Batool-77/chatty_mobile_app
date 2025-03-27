import 'dart:developer';

import 'package:chatty_mobile_app/api/apis.dart';
import 'package:chatty_mobile_app/models/chat_user.dart';
import 'package:chatty_mobile_app/screens/profile_screen.dart';
import 'package:chatty_mobile_app/widgets/chat_user_card.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../helper/dialogs.dart';
import '../main.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<ChatUser> _list = [];
  final List<ChatUser> _searchList = [];
  bool _isSearching = false;

  @override
  void initState() {
    super.initState();
    APIs.getSelfInfo();

    // For setting user status to active
    APIs.updateActiveStatus(true);

    // for updating user active status according to lifecycle events
    // resume -- active or online
    // pause -- inactive or offline
    // The provided code snippet registers a listener for lifecycle events in your
    //Flutter app and updates the user's active status in the database based on app state changes.
    SystemChannels.lifecycle.setMessageHandler((message) {
      log("Message: $message");
      //  If there's no logged-in user, the code doesn't attempt to update the active status.
      if (APIs.auth.currentUser != null) {
        if (message.toString().contains("resume"))
          APIs.updateActiveStatus(true);
        if (message.toString().contains("pause"))
          APIs.updateActiveStatus(false);
      }

      return Future.value(message);
    });
  }

  @override
  Widget build(BuildContext context) {
    // Gesture detector here to hide the keybord when click anywhere on the screen.
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      // To control bac button behaviour while searching in ur app.
      child: PopScope(
        canPop: !_isSearching,
        onPopInvoked: (_) async {
          if (_isSearching) {
            setState(() => _isSearching = !_isSearching);
          } else {
            Navigator.of(context).pop();
          }
        },
        child: Scaffold(
          appBar: AppBar(
            leading: Icon(CupertinoIcons.home),
            // if searching then chow text field otherwie show the "Home screen"
            title: _isSearching
                ? TextField(
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: "Search here (Name, Email..)",
                    ),
                    // to give focus to textfield and open keybor=ead when user clicks on text field
                    autofocus: true,
                    style: TextStyle(fontSize: 17, letterSpacing: 0.5),
                    onChanged: (val) {
                      // Search Logic
                      _searchList.clear();
                      for (var i in _list) {
                        if (i.name.toLowerCase().contains(val.toLowerCase()) ||
                            i.email.toLowerCase().contains(val.toLowerCase())) {
                          _searchList.add(i);
                        }
                        // update search list after searching
                        setState(() {
                          _searchList;
                        });
                      }
                    },
                  )
                : Text("Chatty"),
            // Buttons for Home screen
            actions: [
              // Search Button to search users.
              IconButton(
                  onPressed: () {
                    setState(() {
                      _isSearching = !_isSearching;
                    });
                  },
                  icon: Icon(_isSearching
                      ? CupertinoIcons.clear_circled_solid
                      : Icons.search)),
              // Vertical three dot button. Takes us to profile screen.
              IconButton(
                  onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => ProfileScreen(user: APIs.me)));
                  },
                  icon: Icon(Icons.more_vert))
            ],
          ),
          floatingActionButton: Padding(
            padding: const EdgeInsets.only(bottom: 40, right: 20),
            child: FloatingActionButton(
              backgroundColor: Colors.deepPurple.shade200,
              onPressed: () {
                _addChatUserDialog();
              },
              child: Icon(Icons.add_comment_rounded),
            ),
          ),
          // StreamBuilder widget to manage data fetching from a stream (likely Firebase Firestore)
          //and display a list of users.
          body: StreamBuilder(
              stream: APIs.getAllUsers(),
              builder: (context, snapshot) {
                switch (snapshot.connectionState) {
                  //if data is loading
                  case ConnectionState.waiting:
                  case ConnectionState.none:
                    return const Center(child: CircularProgressIndicator());

                  //if some or all data is loaded then show it
                  case ConnectionState.active:
                  case ConnectionState.done:
                    // Getting Data from Fire Store. the ? coz retruned data can be a null.
                    final data = snapshot.data?.docs;
                    // a ChatUser class and a fromJson method that parses the Firestore document data
                    //into a ChatUser object.
                    _list = data
                            ?.map((e) => ChatUser.fromJson(e.data()))
                            .toList() ??
                        [];

                    if (_list.isNotEmpty) {
                      // This widget creates a scrollable list where each item is built dynamically based on the provided data.
                      return ListView.builder(
                          itemCount:
                              _isSearching ? _searchList.length : _list.length,
                          padding: EdgeInsets.only(top: mq.height * .01),
                          // For bouncy Scroll when u are at the start or end of the users. can be commented.
                          physics: BouncingScrollPhysics(),
                          itemBuilder: (context, index) {
                            return ChatUserCard(
                                user: _isSearching
                                    ? _searchList[index]
                                    : _list[index]);
                            //return Text("Name: ${list[index]}");
                          });
                    } else {
                      return const Center(
                        child: Text(
                          'No Connections Found!',
                          style: TextStyle(fontSize: 20),
                        ),
                      );
                    }
                }
              }),
        ),
      ),
    );
  }

  void _addChatUserDialog() {
    String email = "";

    showDialog(
        context: context,
        builder: (_) => AlertDialog(
              contentPadding: const EdgeInsets.only(
                  left: 24, right: 24, top: 20, bottom: 10),

              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)),

              //title
              title: const Row(
                children: [
                  Icon(
                    Icons.person_add,
                    color: Color.fromARGB(255, 126, 87, 193),
                    size: 28,
                  ),
                  Text('  Add User')
                ],
              ),

              //content
              content: TextFormField(
                maxLines: null,
                onChanged: (value) => email = value,
                decoration: InputDecoration(
                    hintText: "Email ID",
                    prefixIcon: Icon(Icons.email_sharp,
                        color: Color.fromARGB(255, 126, 87, 193)),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15))),
              ),

              //actions
              actions: [
                //cancel button
                MaterialButton(
                    onPressed: () {
                      //hide alert dialog
                      Navigator.pop(context);
                    },
                    child: const Text(
                      'Cancel',
                      style: TextStyle(
                          color: Color.fromARGB(255, 126, 87, 193),
                          fontSize: 16),
                    )),

                //update button
                MaterialButton(
                    onPressed: () async {
                      //hide alert dialog
                      Navigator.pop(context);
                      if (email.isNotEmpty)
                        await APIs.addChatUser(email).then((value) {
                          if (!value) {
                            Dialogs.showSnackBar(
                                context, "Email does not Exists!");
                          }
                        });
                    },
                    child: const Text(
                      'Add',
                      style: TextStyle(
                          color: Color.fromARGB(255, 126, 87, 193),
                          fontSize: 16),
                    ))
              ],
            ));
  }
}
