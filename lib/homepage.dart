import 'package:flutter/material.dart';
import 'package:whats_app/widget/appbar.dart';
import 'package:whats_app/widget/inputfieldwidget.dart';
import 'package:whats_app/widget/message_widget.dart';

import 'core/colors.dart';
import 'core/images.dart';
import 'model/messages.dart';

class Homepage extends StatelessWidget {
   Homepage({super.key});

  final List<Message>messages =[
    Message(textMessage:"Hello",isSender: false),
    Message(textMessage:"Hello!",isSender: true),
    Message(textMessage:"  Hey! Have you ever thought about how random moments can sometimes turn into the best memories? It’s like the universe loves to surprise us when we least expect it!",isSender:false),
    Message(image:ImageApp.route_chat,isSender: false),
    Message(textMessage:"what a Great Content Tp learn Flutter!",isSender: true),

  ];
  @override
  Widget build(BuildContext context) {
    // return Scaffold(
    //   appBar: AppBar(backgroundColor:AppColors.green,),
    //   body:Container(
    //     width: double.infinity,
    //     height: double.infinity,
    //     decoration: BoxDecoration(color: AppColors.Black,
    //         image:DecorationImage(image: AssetImage
    //       ("assets/images/bg_whats.png"),
    //         fit: BoxFit.cover)),
    //   ),
    // );
    return  Container(
      decoration: BoxDecoration(
          color: AppColors.Black,
          image: DecorationImage(
              image: AssetImage(ImageApp.bgImage),
              fit: BoxFit.cover)
      ),
      child:
      Scaffold(
        backgroundColor:Colors.transparent,
        appBar:WhatsAppBar(),
        body: Column(
          children: [
            Expanded(child:
            ListView.separated(
              padding: const EdgeInsets.all(16),
              separatorBuilder: (context,int index)=> SizedBox(height: 16,),
              itemBuilder: ( context,int index)=>MessageWigget(textMessage:messages[index]),
              itemCount: messages.length,
            ),
            ),
            InputFieldWidget()
          ],
        ),
      ),
    );
  }
}

