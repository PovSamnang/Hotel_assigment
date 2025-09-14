import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hotel_ass/pages/expolre_screen.dart';
import 'package:hotel_ass/pages/profile_screen.dart';
import 'login_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  String? userName;
  String? userEmail;


  void loadUserData() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      DocumentSnapshot doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .get();

      setState(() {
        userName = doc['name'];
        userEmail = user.email;
      });
    }
  }

  void logout() async {
    await FirebaseAuth.instance.signOut();
    Navigator.pushReplacement(
        context, MaterialPageRoute(builder: (_) => const LoginScreen()));
  }

  int selectedIndex = 0;
  late final List<Widget> pages;
  @override
  void initState() {
    pages =[
      const ExploreScreen(),
      const Scaffold(),
      const Scaffold(),
      const ProfileScreen(),
    ];
    super.initState();
    loadUserData();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey, // Needed to control drawer
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            UserAccountsDrawerHeader(
              accountName: Text(userName ?? "Loading..."),
              accountEmail: Text(userEmail ?? "Loading..."),
              currentAccountPicture: const CircleAvatar(
                backgroundImage: AssetImage("assets/profile.png"),
              ),
              decoration: const BoxDecoration(color: Colors.teal),
            ),
            ListTile(
              leading: const Icon(Icons.info),
              title: const Text("About Us"),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.phone_in_talk),
              title: const Text("Contact Us"),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.campaign),
              title: const Text("Promotions"),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.help),
              title: const Text("FAQs"),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.feedback),
              title: const Text("Feedback"),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.description),
              title: const Text("Terms of Use"),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text("My Profile"),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.lock),
              title: const Text("Change Password"),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text("Logout"),
              onTap: logout,
            ),
          ],
        ),
      ),
      appBar: AppBar(
         // Username pi firebase
            title: Align(
              alignment: Alignment.centerRight,
              child: Text(
                userName != null ? "Welcome, $userName" : "Loading...",
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.settings, color: Colors.black),
          onPressed: () {
            _scaffoldKey.currentState?.openDrawer(); // Opens drawer
          },
        ),
      
      ),


      body: pages[selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.black,
        elevation: 4, iconSize: 32,
        selectedLabelStyle: TextStyle(fontWeight: FontWeight.bold),
        type: BottomNavigationBarType.fixed, 
        currentIndex: selectedIndex,
        onTap: (index){
          setState(() {
            selectedIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Image.network(
              "https://icons.veryicon.com/png/o/miscellaneous/ios-apple-icon/ios-search-10.png",
              height: 30,
              color: selectedIndex==0? Colors.blue:Colors.black,
            ),
            label: "Explore",
          ),
          BottomNavigationBarItem(
            icon: Image.network(
              "https://cdn-icons-png.flaticon.com/128/5662/5662990.png",
              height: 25,
              color: selectedIndex==1? Colors.blue:Colors.black,
            ),
            label: "Saved",
          ),
          BottomNavigationBarItem(
            icon: Image.network(
              "https://cdn-icons-png.flaticon.com/128/7322/7322265.png",
              height: 25,
              color: selectedIndex==2? Colors.blue:Colors.black,
            ),
            label: "Bookings",
          ),
          BottomNavigationBarItem(
            icon: Image.network(
              "https://cdn-icons-png.flaticon.com/128/1144/1144760.png",
              height: 30,
              color: selectedIndex==3? Colors.blue:Colors.black,
            ),
            label: "Profile",
          ),
        ],
      ),
    );
  }

}
