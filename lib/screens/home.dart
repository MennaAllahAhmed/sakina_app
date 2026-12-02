// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:sakina_app/class/elements.dart';
import 'package:sakina_app/screens/sound.dart';
import 'package:sakina_app/widgets/button.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int selectedIndex = 0;
  final List<Elements> items = [
    Elements(name: '', image: '😐', backgroundcolor: Colors.white, sound: ''),
    Elements(
      name: 'Anxiety',
      image: '😰',
      backgroundcolor: Color(0xff84A98C),
      sound: 'sound/Anxiety.m4a',
    ),
    Elements(
      name: 'Regret',
      image: '🙇‍♀️',
      backgroundcolor: Color(0xffB39DDB),
      sound: 'sound/regret.m4a',
    ),
    Elements(
      name: 'Sad',
      image: '😔',
      backgroundcolor: Color(0xff4A90E2),
      sound: 'sound/sad.m4a',
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: items[selectedIndex].backgroundcolor,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 30),
            child: Text('i\'m feeling', style: TextStyle(fontSize: 70)),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 30),
            child: Text(
              items[selectedIndex].image,
              style: TextStyle(fontSize: 150),
            ),
          ),
          Text(items[selectedIndex].name, style: TextStyle(fontSize: 50)),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: List.generate(items.length - 1, (index) {
              return Padding(
                padding: const EdgeInsets.fromLTRB(27, 70, 27, 60),
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedIndex = index + 1;
                    });
                  },
                  child: Button(elements: items[index + 1]),
                ),
              );
            }),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          Sound(index: selectedIndex, element: items),
                    ),
                  );
                },
                child: Text('continue', style: TextStyle(fontSize: 20)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
