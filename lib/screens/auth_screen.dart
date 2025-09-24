import 'package:flutter/material.dart';
import 'package:foodora_app_73azn/controllers/authTab.dart';
import 'package:foodora_app_73azn/theme.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<StatefulWidget> createState() => AuthScreenState();
}

//it implments singleTickerProvider for the tabBar
class AuthScreenState extends State<AuthScreen>
    with SingleTickerProviderStateMixin {
  @override
  void initState() {
    super.initState();
    //transfer the controller to the auth tab controllers
    AuthTabControllers.tab = TabController(length: 3, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFFFFF),
      body: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            top: -140,
            left: -110,
            child: Container(
              clipBehavior: Clip.none,
              width: 550,
              height: 400,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: AppTheme.gradient.reversed.toList(),
                  begin: AlignmentGeometry.centerLeft,
                  end: AlignmentGeometry.bottomRight,
                ),

                shape: BoxShape.circle,
              ),
              child: ClipOval(
              
                child: Image.asset(
                  "assets/img/food.webp",
                  opacity: AlwaysStoppedAnimation(0.1),
              
                ),
              ),
            ),
          ),
          Positioned(
            left: 80,
            top: 80,
            child: Image.asset("assets/img/logo.png", width: 150),
          ),
          Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxHeight: 550),
              child: SingleChildScrollView(
                child: Container(
                  clipBehavior: Clip.antiAlias,
                  padding: EdgeInsets.only(
                    left: 40,
                    right: 40,
                    top: 30,
                    bottom: 30,
                  ),

                  width: 300,

                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(40)),
                    boxShadow: [
                      BoxShadow(color: Color(0xFF000000), blurRadius: 2),
                    ],
                    color: Colors.white,
                  ),
                  child: Column(
                    spacing: 40,
                    children: [
                      TabBar(
                        labelColor: Colors.white,
                        unselectedLabelColor: AppTheme.gradient[0],
                        dividerColor: Colors.white,
                        indicatorSize: TabBarIndicatorSize.values[0],
                        indicator: BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(40)),
                          color: AppTheme.gradient[0],
                        ),
                        controller: AuthTabControllers.tab,
                        tabs: [Text("login"), Text("signup")],
                        onTap: (v) {
                          setState(() {});
                        },
                      ),

                      AuthTabControllers.views[AuthTabControllers.tab!.index],
                      Text("OR"),
                      Row(
                        spacing: 40,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image(image: AssetImage("assets/img/facebook.png")),
                          Image(image: AssetImage("assets/img/twitter.png")),
                          Image(image: AssetImage("assets/img/google.png")),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
