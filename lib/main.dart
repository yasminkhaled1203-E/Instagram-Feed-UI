import 'package:task5/post.dart';
import 'package:task5/postwidget.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Colors.black,
          title: Row(
            children: [
              Text(
                "Instagram",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Icon(Icons.keyboard_arrow_down, color: Colors.white),
            ],
          ),

          actions: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Icon(Icons.add, color: Colors.white),
                SizedBox(width: 15,),
                Icon(Icons.favorite_border, color: Colors.white),
                SizedBox(width: 15,),
                Icon(Icons.chat_bubble_outline, color: Colors.white),
              ],
            ),
          ],
        ),
        body: ListView.separated(
          itemCount: posts.length,
          itemBuilder: (context, index) {
            return PostWidget(post: posts[index]);
          },
          separatorBuilder: ((context, index) {
            return SizedBox(height: 20);
          }),
        ),
      ),
    ),
  );
}
