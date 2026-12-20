import 'package:task5/post.dart';
import 'package:material_ui/material_ui.dart';
class PostWidget extends StatelessWidget {
  final Post post;
  const PostWidget({required this.post, super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // profile row (dynamic network image)
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          child: Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundImage: NetworkImage(post.user?.profileImage ?? ""),
              ),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  post.user?.name ?? "",
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
              Icon(Icons.more_horiz, color: Colors.white),
            ],
          ),
        ),

        Image.network(
          post.postImage ?? "",
          width: double.infinity,
          height: 380,
          fit: BoxFit.cover,
        ),

        Padding(
          padding: EdgeInsets.all(10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Icons.favorite_border, color: Colors.white),
                  SizedBox(width: 15),
                  Icon(Icons.mode_comment_outlined, color: Colors.white),
                  SizedBox(width: 15),
                  Icon(Icons.send_outlined, color: Colors.white),
                ],
              ),
              Row(
                children: [
                  Icon(Icons.circle, size: 7, color: Colors.blue),
                  SizedBox(width: 6),
                  Icon(Icons.circle, size: 7, color: Colors.grey),
                  SizedBox(width: 6),
                  Icon(Icons.circle, size: 7, color: Colors.grey),
                  SizedBox(width: 6),
                  Icon(Icons.circle, size: 7, color: Colors.grey),
                ],
              ),
              Icon(Icons.download, color: Colors.white),
            ],
          ),
        ),

        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: Row(
            children: [
              CircleAvatar(
                radius: 9,
                backgroundImage: NetworkImage(post.user?.profileImage ?? ""),
              ),
              SizedBox(width: 8),
              Text(
                post.likedBy ?? "",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),


        Padding(
          padding: EdgeInsets.all(10),
          child: Text(
            post.caption ?? "",
            style: TextStyle(color: Colors.white),
          ),
        ),


        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundImage: NetworkImage(post.user?.profileImage ?? ""),
              ),
              SizedBox(width: 10),
              Expanded(
                child: Container(
                  height: 45,
                  padding: EdgeInsets.symmetric(horizontal: 14),
                  alignment: Alignment.centerLeft,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Text(
                    "Add comment..",
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}