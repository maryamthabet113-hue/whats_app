import 'package:flutter/material.dart';
import '../core/colors.dart';
import '../core/images.dart';

class WhatsAppBar extends StatelessWidget implements PreferredSizeWidget {
  const WhatsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      foregroundColor: AppColors.white,
      backgroundColor:AppColors.green,
      leading:InkWell(onTap:(){},child: Icon(Icons.arrow_back_ios,)),
      //IconButton( onPressed: (){},icon:Icon(Icons.arrow_back_ios,color: Colors.white,)),
      //Text("  <", style: TextStyle(fontSize: 30,color:AppColors.white),),
      titleSpacing: 0,
      leadingWidth: 40,
      title:
      Row(children: [CircleAvatar(
        radius:25,
        backgroundImage:AssetImage(ImageApp.profileImage),
      ),
        SizedBox(width: 8),
        Text("Maryam Thabet",style: TextStyle(fontWeight:FontWeight.bold,fontSize: 14)),
      ]),
      centerTitle: false,
      actions:[
//        Row
//    (children:
//    [ InkWell(onTap: (){},child: Icon(Icons.call,),),
//      InkWell(onTap: (){},child: Icon(Icons.videocam_outlined),),
//      InkWell(onTap: (){},child: Icon(Icons.more_vert),),
//
// ]),
        IconButton(onPressed: (){}, icon:Icon(Icons.call)),
        IconButton(onPressed: (){}, icon: Icon(Icons.videocam_outlined)),
        IconButton(onPressed: (){}, icon:Icon(Icons.more_vert)),
      ],


    );;
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => const Size(100,64);
}


