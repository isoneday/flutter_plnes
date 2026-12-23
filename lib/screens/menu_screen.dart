import 'package:flutter/material.dart';
import 'package:flutter_app_day1/screens/dashboard_screen.dart';
import 'package:flutter_app_day1/screens/imagepicker_screen.dart';
import 'package:flutter_app_day1/screens/labs_home.dart';
import 'package:flutter_app_day1/screens/product_form_screen.dart';
import 'package:flutter_app_day1/screens/product_list_screen.dart';
import 'package:flutter_app_day1/screens/profile_screen.dart';
import 'package:flutter_app_day1/screens/ui_screen.dart';
import 'package:hugeicons/hugeicons.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color.fromARGB(255, 20, 162, 186),
              Color.fromARGB(255, 20, 162, 186),
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(15, 50, 15, 25),
            child: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxHeight: 800),
                child: Column(
                  children: [
                    _header(context),
                    SizedBox(height: 40),
                    _menu(
                      cardItem(
                        icon: HugeIcons.strokeRoundedCalendar01,
                        tittle: "Widget",
                        subTitle: "Design Widget",
                        detail: "5 items",
                        colorIcon: Colors.blue.shade200,
                        screen: UiScreen(),
                        context: context,
                      ),

                      cardItem(
                        icon: HugeIcons.strokeRoundedShoppingBag01,
                        tittle: "Product",
                        subTitle: "product, item",
                        detail: "4 items",
                        colorIcon: const Color.fromRGBO(239, 154, 154, 1),
                        screen: ProductListScreen(),
                        context: context,
                      ),
                    ),
                    SizedBox(height: 20),
                    _menu(
                      cardItem(
                        icon: HugeIcons.strokeRoundedLocation01,
                        tittle: "LAyout",
                        subTitle: "PLN Pusat Sertifikasi",
                        detail: "4 items",
                        colorIcon: Colors.red.shade200,
                        screen: LabsHome(),
                        context: context,
                      ),
                      cardItem(
                        icon: HugeIcons.strokeRoundedShoppingBag01,
                        tittle: "Image Picker",
                        subTitle: "image, galery",
                        detail: "4 items",
                        colorIcon: Colors.yellow.shade200,
                        screen: ImagepickerScreen(),
                        context: context,
                      ),
                    ),
                    SizedBox(height: 20),
                    _menu(
                      cardItem(
                        icon: HugeIcons.strokeRoundedDashboardCircle,
                        tittle: "Dashboard",
                        subTitle: "Homework, Design",
                        detail: "4 items",
                        colorIcon: Colors.yellow.shade200,
                        screen: DashboardScreen(),
                        context: context,
                      ),

                      cardItem(
                        icon: HugeIcons.strokeRoundedSettings01,
                        tittle: "Settings",
                        subTitle: "Settings",
                        detail: "4 items",
                        colorIcon: Colors.purple.shade200,
                        screen: UiScreen(),
                        context: context,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget cardItem({
    required List<List<dynamic>> icon,
    required String tittle,
    required Color colorIcon,
    required String subTitle,
    required String detail,
    required Widget screen,
    required BuildContext context,
  }) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => screen),
        );
      },
      child: Container(
        constraints: BoxConstraints(minHeight: 170),
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 17),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: Color.fromARGB(255, 18, 93, 114).withValues(alpha: 0.15),
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 12)],
        ),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            HugeIcon(icon: icon, color: colorIcon, size: 40.0),
            SizedBox(height: 15),

            Text(
              tittle,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: colorIcon,
                fontSize: 17,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 5),
            Text(
              subTitle,
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.purple[50], fontSize: 11),
            ),
            SizedBox(height: 5),
            Text(
              detail,
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.purple[50], fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }

  Widget _header(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "PLN Electicity Services",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 4),
              Text(
                "Mobile Apps",
                style: TextStyle(color: Colors.white70, fontSize: 15),
              ),
            ],
          ),
        ),
        SizedBox(width: 13),
        Padding(
          padding: EdgeInsets.only(right: 7),
          child: Badge(
            label: Text('1'),
            backgroundColor: Colors.redAccent,
            child: Icon(Icons.chat_rounded, color: Colors.white, size: 30),
          ),
        ),
        Padding(
          padding: EdgeInsets.only(right: 7),
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ProfileScreen()),
              );
            },
            child: Icon(Icons.person, color: Colors.white, size: 30),
          ),
        ),
      ],
    );
  }

  Widget _menu(Widget left, Widget right) {
    return IntrinsicHeight(
      child: Row(
        children: [
          Expanded(child: left),
          SizedBox(width: 19),
          Expanded(child: right),
        ],
      ),
    );
  }
}
