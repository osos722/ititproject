import 'package:flutter/cupertino.dart';

class ProfileImage extends StatelessWidget {
  const ProfileImage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 90,
        height: 90,
        decoration:const BoxDecoration(
          shape: BoxShape.circle,
          image: DecorationImage(image: AssetImage('assetsImage/avatar.jpg'),
          fit: BoxFit.cover
          )
        ),
        ),
    );
  }
}