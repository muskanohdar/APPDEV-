home.dart
import 'package:flutter/material.dart';
import 'data.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});


  @override
  State<HomeScreen> createState() => _HomeScreenState();
}


class _HomeScreenState extends State<HomeScreen> {


  String output = "Click any operation";


  Widget infoTile(String key, String value) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(16),


      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.05),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: Colors.white12,
        ),
      ),


      child: Row(
        children: [


          const Icon(
            Icons.web,
            color: Colors.redAccent,
          ),


          const SizedBox(width: 15),


          Expanded(
            child: Text(
              key,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),


          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              color: Colors.white70,
            ),
          )


        ],
      ),
    );
  }


  @override
  Widget build(BuildContext context) {


    return Scaffold(


      body: SafeArea(


        child: SingleChildScrollView(


          padding: const EdgeInsets.all(20),


          child: Column(


            crossAxisAlignment: CrossAxisAlignment.start,


            children: [


              const SizedBox(height: 15),


              const Center(
                child: CircleAvatar(
                  radius: 45,
                  backgroundColor: Colors.red,
                  child: Icon(
                    Icons.web,
                    size: 50,
                    color: Colors.white,
                  ),
                ),
              ),


              const SizedBox(height: 20),


              const Center(
                child: Text(
                  "SpiderVerse Database",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),


              const SizedBox(height: 8),


              const Center(
                child: Text(
                  "Learn Dart Maps with Spider-Man",
                  style: TextStyle(
                    color: Colors.white70,
                  ),
                ),
              ),


              const SizedBox(height: 35),


              Container(


                padding: const EdgeInsets.all(20),


                decoration: BoxDecoration(


                  gradient: const LinearGradient(
                    colors: [
                      Color(0xffB71C1C),
                      Color(0xff311B92),
                    ],
                  ),


                  borderRadius: BorderRadius.circular(25),


                ),


                child: Column(


                  crossAxisAlignment: CrossAxisAlignment.start,


                  children: [


                    const Text(
                      "Current Map",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),


                    const SizedBox(height: 20),


                    ...hero.entries.map(
                      (entry) =>
                          infoTile(entry.key, entry.value),
                    ),


                  ],
                ),
              ),


              const SizedBox(height: 30),


              const Text(
                "Map Operations",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),


              const SizedBox(height: 20),


              GridView.count(


                shrinkWrap: true,


                physics:
                    const NeverScrollableScrollPhysics(),


                crossAxisCount: 2,


                childAspectRatio: 2.7,


                crossAxisSpacing: 12,


                mainAxisSpacing: 12,


                children: [


                  operationButton("Access Suit"),


                  operationButton("Add Power"),


                  operationButton("Update Suit"),


                  operationButton("Remove Enemy"),


                  operationButton("Show Keys"),


                  operationButton("Show Values"),


                  operationButton("Map Length"),


                  operationButton("Reset"),


                ],
              ),


              const SizedBox(height: 30),


              Container(


                width: double.infinity,


                padding: const EdgeInsets.all(20),


                decoration: BoxDecoration(


                  color: Colors.black,


                  borderRadius: BorderRadius.circular(20),


                  border: Border.all(
                    color: Colors.greenAccent,
                  ),


                ),


                child: Column(


                  crossAxisAlignment:
                      CrossAxisAlignment.start,


                  children: [


                    const Text(
                      "Console Output",
                      style: TextStyle(
                        color: Colors.greenAccent,
                        fontWeight: FontWeight.bold,
                      ),
                    ),


                    const SizedBox(height: 12),


                    Text(
                      output,
                      style: const TextStyle(
                        color: Colors.greenAccent,
                        fontSize: 18,
                      ),
                    ),


                  ],
                ),
              ),


            ],
          ),
        ),
      ),
    );
  }


Widget operationButton(String title) {
  return ElevatedButton(
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.red.shade700,
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
    ),
    onPressed: () {
      setState(() {
        switch (title) {
          case "Access Suit":
            output = "Suit : ${hero["Suit"]}";
            break;


          case "Add Power":
            hero["Power"] = "Spider Sense";
            output = "Power Added Successfully!";
            break;


          case "Update Suit":
            hero["Suit"] = "Black Suit";
            output = "Suit Updated Successfully!";
            break;


          case "Remove Enemy":
            hero.remove("Enemy");
            output = "Enemy Removed Successfully!";
            break;


          case "Show Keys":
            output = hero.keys.join("\n");
            break;


          case "Show Values":
            output = hero.values.join("\n");
            break;


          case "Map Length":
            output = "Total Entries : ${hero.length}";
            break;


          case "Reset":
            hero.clear();


            hero.addAll({
              "Hero": "Peter Parker",
              "Suit": "Iron Spider",
              "City": "New York",
              "Enemy": "Venom",
            });


            output = "Database Reset Successfully!";
            break;
        }
      });
    },
    child: Text(
      title,
      textAlign: TextAlign.center,
    ),
  );
} }