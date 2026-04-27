import 'package:ecommerce/pages/home_page.dart';
import 'package:ecommerce/pages/login.dart';
import 'package:ecommerce/services/firebase/auth.dart';
import 'package:flutter/material.dart';

class RedirectionPage extends StatefulWidget {
  const RedirectionPage({super.key});

  @override
  State<RedirectionPage> createState() => _RedirectionPageState();
}

class _RedirectionPageState extends State<RedirectionPage> {
  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: Auth().authStatechange,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return CircularProgressIndicator();
        } else if (snapshot.hasData) {
          return MyHomePage(title: "Home page");
        } else {
          return LoginPage(title: "Login page");
        }
      },
    );
  }
}
