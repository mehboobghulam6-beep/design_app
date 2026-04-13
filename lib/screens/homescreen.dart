import 'package:designapp/screens/cartscreen.dart';
import 'package:designapp/screens/splashscreen.dart';
import 'package:designapp/widgets/customGridView.dart';
import 'package:designapp/widgets/customListView.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Padding(
        padding: EdgeInsets.all(16),
        child: Container(
          height: 70,
          decoration: BoxDecoration(
            color: Colors.brown[200],
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              IconButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => Splashscreen()),
                  );
                },
                icon: Icon(Icons.home, color: Colors.white),
              ),
              Icon(Icons.fire_truck, color: Colors.white),
              Icon(Icons.grid_view, color: Colors.white),
              Icon(Icons.person, color: Colors.white),
            ],
          ),
        ),
      ),
      backgroundColor: Color(0xFFE6E6DA),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Color(0xF7CFBCA7),
        title: Row(
          children: [
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Homescreen()),
                );
              },
              child: Text(
                "Fashion",
                style: GoogleFonts.lato(
                  fontSize: 24,
                  fontStyle: FontStyle.italic,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Spacer(),
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Cartscreen()),
                );
              },
              child: Container(
                padding: EdgeInsets.all(7),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(7),
                  color: Colors.white,
                ),
                width: 35,
                height: 35,
                child: Image.asset("assets/images/shopping.png"),
              ),
            ),

            SizedBox(width: 20),
            Container(
              width: 35,
              height: 35,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(7),
              ),
              child: Icon(Icons.menu),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(25),
              color: Color(0xF7CFBCA7),
              height: 100,
              child: Card(
                child: Center(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: "Search",
                      prefixIcon: Icon(Icons.search),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.all(8),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            SizedBox(height: 40, child: Customlistview()),
            SizedBox(height: 20),
            Row(
              children: [
                SizedBox(width: 150),
                Text(
                  "                             All Collection",
                  style: GoogleFonts.inter(fontSize: 14),
                ),
              ],
            ),
            SizedBox(height: 20),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25),
                child: Customgridview(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
