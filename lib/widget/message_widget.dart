import 'package:flutter/material.dart';

import '../core/colors.dart';
import '../model/messages.dart';
//import 'package:whatsapp_ass/core/colors.dart';
//import 'package:whatsapp_ass/model/messages.dart';
class MessageWigget extends StatelessWidget {
  final Message textMessage;
  const MessageWigget ({required this.textMessage,super.key});
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: textMessage.isSender?
      MainAxisAlignment.end :MainAxisAlignment.start,
      children: [
        Container(
          padding:EdgeInsets.all(8),
          constraints: BoxConstraints(
            maxWidth: MediaQuery.of(context).size.width *0.7,
          ),
          decoration: BoxDecoration(
              color: textMessage.isSender? AppColors.gray :AppColors.green,
              borderRadius: BorderRadius.only(
                  bottomLeft:const Radius.circular(16),
                  bottomRight:const Radius.circular(16),
                  topLeft: Radius.circular(textMessage.isSender? 16 :0),
                  topRight: Radius.circular(textMessage.isSender? 0 :16)
              )
          ),
          child: Column(
            crossAxisAlignment:
            textMessage.isSender? CrossAxisAlignment.end :CrossAxisAlignment.start,
            children: [
              if (textMessage.textMessage!=null)
                Text(textMessage.textMessage!,
                  style: TextStyle(
                      color: AppColors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w700),),
              if(textMessage.image!=null && textMessage.textMessage !=null)
                SizedBox(height: 8,),
              if(textMessage.image!=null)
                ClipRRect(borderRadius:BorderRadius.circular(8),
                    child: Image.asset(textMessage.image!))
            ],
          ),
        ),
      ],
    );
  }
}
