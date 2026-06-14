import 'package:flutter/material.dart';
import 'package:flutter_application_project/view/screen/login_page.dart';
import 'package:flutter_application_project/view/screen/signup.dart';
import 'package:get/get.dart';

class Welcome extends StatelessWidget {
  const Welcome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image.asset(
            "assets/images/photo_2025-11-30_15-21-01.jpg",
            fit: BoxFit.cover,
            height: double.infinity,
            width: double.infinity,
          ),
          Positioned(
            left: -100,
            right: -100,
            bottom: -315,
            child: CircleAvatar(
              radius: 300,
              backgroundColor: Colors.white,
              child: Positioned(
                left: 0,
                right: 0,
                bottom: 123414,
                child: Column(
                  children: [
                    SizedBox(
                      height: 45,
                    ),
                    Text(
                      "1".tr,
                      style: TextStyle(
                        fontSize: 30,
                        color: Colors.black,
                        fontFamily: 'Pacifico',
                      ),
                    ),
                    SizedBox(
                      height: 15,
                    ),
                    Text(
                      "2".tr,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.grey,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                    SizedBox(
                      height: 15,
                    ),
                    MaterialButton(
                      onPressed: () {
                        Navigator.of(context).push(MaterialPageRoute(
                            builder: (context) => LoginView()));
                      },
                      padding: EdgeInsets.symmetric(horizontal: 40),
                      color: Colors.grey[800],
                      shape: StadiumBorder(),
                      child: Text(
                        "3".tr,
                        style: TextStyle(
                          color: Colors.white,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 0,
                    ),
                    MaterialButton(
                      onPressed: () {
                        Navigator.of(context).push(
                            MaterialPageRoute(builder: (context) => SignUpView()));
                      },
                      padding: EdgeInsets.symmetric(horizontal: 32),
                      shape: StadiumBorder(
                          side: BorderSide(color: Colors.grey, width: 2)),
                      child: Text(
                        "4".tr,
                        style: TextStyle(color: Colors.grey[800]),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
