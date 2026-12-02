import 'package:audioplayers/audioplayers.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:sakina_app/class/elements.dart';

// ignore: must_be_immutable
class Sound extends StatefulWidget {
  Sound({super.key, required this.index, required this.element});
  int index;
  final List<Elements> element;
  final player = AudioPlayer();

  @override
  State<Sound> createState() => _SoundState();
}

class _SoundState extends State<Sound> {
  bool isPlaying = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: widget.element[widget.index].backgroundcolor,
      appBar: AppBar(
        backgroundColor: widget.element[widget.index].backgroundcolor,
        title: Center(
          child: Text(
            widget.element[widget.index].name,
            style: TextStyle(fontSize: 25),
          ),
        ),
      ),
      body: Column(
        children: [
          Spacer(flex: 1),
          Center(
            child: CircleAvatar(
              radius: 150,
              backgroundImage: AssetImage('assets/images/unnamed.png'),
            ),
          ),
          Spacer(flex: 1),
          IconButton(
            onPressed: () {
              if (isPlaying) {
                widget.player.stop();
              } else {
                widget.player.play(
                  AssetSource(widget.element[widget.index].sound),
                );
              }
              setState(() {
                isPlaying = !isPlaying;
              });
            },
            icon: Icon(isPlaying?Icons.stop:Icons.play_arrow,size: 60,color: Colors.white,),
          ),
          Spacer(flex: 1),
        ],
      ),
    );
  }
}
