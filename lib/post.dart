import 'package:task5/user.dart';

class Post {
  User? user;
  String? postImage;
  String? caption;
  String? likedBy;

  Post({
    required this.user,
    required this.postImage,
    required this.caption,
    required this.likedBy,
  });
}
List<Post> posts = [
  Post(
    user: User(
      name: "Esraa.beltagy",
      profileImage: "https://picsum.photos/id/237/200/200",
    ),
    postImage: "https://picsum.photos/id/292/800/800",
    caption: "I am a flutter developer, i learn flutter in Eraa-soft",
    likedBy: "Liked by Flutter Developer and 44 others",
  ),
  Post(
    user: User(
      name: "Ahmed.ali",
      profileImage: "https://picsum.photos/id/1005/200/200",
    ),
    postImage: "https://picsum.photos/id/1080/800/800",
    caption: "Learning ListView step by step",
    likedBy: "Liked by Flutter Developer and 12 others",
  ),
  Post(
    user: User(
      name: "Sara.mohamed",
      profileImage: "https://picsum.photos/id/1011/200/200",
    ),
    postImage: "https://picsum.photos/id/1025/800/800",
    caption: "Network image is dynamic",
    likedBy: "Liked by Flutter Developer and 30 others",
  ),
];