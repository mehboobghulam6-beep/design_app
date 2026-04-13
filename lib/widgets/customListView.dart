import 'package:flutter/material.dart';

class Customlistview extends StatefulWidget {
  const Customlistview({super.key});

  @override
  State<Customlistview> createState() => _CustomlistviewState();
}
class _CustomlistviewState extends State<Customlistview> {
  List categorylist = ['All', 'Man', 'Woman', "Shirt's", "Pant's", "Outfit"];
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: categorylist.length,
      itemBuilder: (context, index) {
        return InkWell(
          child: Row(
            children: [SizedBox(width: 26),
              Text(categorylist[index], style: TextStyle(fontSize: 18)),
            ],
          ),
        );
      },
    );
  }
}
