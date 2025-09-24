import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:foodora_app_73azn/controllers/authTab.dart';
import 'package:foodora_app_73azn/controllers/items.dart';
import 'package:foodora_app_73azn/theme.dart';

class HomePageScreen extends StatefulWidget {
  const HomePageScreen({super.key});

  @override
  State<StatefulWidget> createState() => HomePageScreenState();
}

class HomePageScreenState extends State<HomePageScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          CircleAvatar(
            backgroundColor: Colors.white,
            child: Icon(CupertinoIcons.person_fill),
          ),
        ],
      ),
      drawer: Drawer(
        child: SafeArea(
          child: Container(
            padding: EdgeInsets.all(15),
            child: Column(
              children: [
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                      Navigator.of(context).pop();

                      setState(() {});
                    },
                    child: Text(
                      "logout",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: Container(
          padding: EdgeInsets.only(left: 30, right: 30, top: 20, bottom: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 20,

            children: [
              Column(
                children: [
                  Text("Choose the ", style: TextStyle(fontSize: 25)),
                  Text(
                    "Food you love",
                    style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              Container(
                width: double.infinity,
                height: 36,
                child: SearchBar(
                  hintText: "Search for a food item",
                  elevation: WidgetStatePropertyAll(1),
                  backgroundColor: WidgetStatePropertyAll(Colors.white),
                  hintStyle: WidgetStatePropertyAll(
                    TextStyle(fontSize: 15, color: Colors.grey),
                  ),
                ),
              ),

              Text("Catagories", style: TextStyle(fontSize: 25)),
              Container(
                width: double.infinity,
                height: 100,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: ItemsController.catagoryes.length,
                  separatorBuilder: (BuildContext context, int index) {
                    return SizedBox(width: 20.0);
                  },
                  itemBuilder: (BuildContext context, int index) {
                    return ChoiceChip(
                      padding: EdgeInsets.only(top: 25, left: 30, right: 30),
                      showCheckmark: false,
                      selectedColor: AppTheme.gradient[0],

                      label: Center(child: ItemsController.catagoryes[index]),

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.all(
                          Radius.circular(30),
                        ),
                      ),
                      selected: ItemsController.cur == index,
                      onSelected: (value) {
                        ItemsController.cur = value ? index : 0;
                        setState(() {});
                      },
                    );
                  },
                ),
              ),
              ItemsController.title[ItemsController.cur],
              Container(
                width: double.infinity,
                height: 200,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    return InkWell(
                      onTap: () {
                        ItemsController.curFood = index;
                        setState(() {});
                      },
                      child: Container(
                        padding: EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(25)),
                          gradient: LinearGradient(
                            colors: index == ItemsController.curFood
                                ? AppTheme.gradient
                                : [Colors.white, Colors.white],
                          ),
                        ),
                        child: ItemsController.food[ItemsController.cur][index],
                      ),
                    );
                  },

                  separatorBuilder: (context, index) {
                    return SizedBox(width: 40);
                  },
                  itemCount: ItemsController.food[ItemsController.cur].length,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
