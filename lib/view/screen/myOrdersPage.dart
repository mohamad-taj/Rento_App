// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:flutter_application_project/view/screen/UpcomingOrdersTab.dart';
import 'package:flutter_application_project/view/screen/ordersTab.dart';
import 'package:get/get.dart';

class MyOrdersPage extends StatefulWidget {
  const MyOrdersPage({super.key});
  @override
  createState() => _MyOrdersPage();
}
// ignore: camel_case_types
class _MyOrdersPage extends State<MyOrdersPage> {
  
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
          title: Text(
            "71".tr,
            style: TextStyle(color: Colors.black),
          ),
          bottom: TabBar(
            indicatorColor: Colors.blue,
            labelColor: Colors.blue,
            unselectedLabelColor: Colors.grey,
            tabs: [
              Tab(text: '72'.tr),
              Tab(text: '73'.tr),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            OrdersTab(),
            UpcomingOrdersTab(),
          ],
        ),
      ),
    );
  }
}
