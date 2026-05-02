import 'package:flutter/material.dart';

import '../core/colors.dart';
//import 'package:whatsapp_ass/core/colors.dart';


class InputFieldWidget extends StatelessWidget {
  const InputFieldWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(
            child: TextFormField(
              style:  TextStyle(fontSize: 15
                  ,fontWeight:FontWeight.bold ,
                  color: AppColors.white),
              cursorColor: AppColors.green,
              decoration: InputDecoration(
                hintText: "Type a Message...",
                hintStyle: TextStyle(fontSize: 15
                    ,fontWeight:FontWeight.bold ,
                    color: AppColors.white),
                prefixIcon:Icon(Icons.camera_alt_outlined,color: AppColors.white,) ,
                suffixIcon:Icon(Icons.send,color: AppColors.white) ,
                disabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(1000),
                    borderSide: BorderSide(width: 1,color:AppColors.green)
                ),
                enabledBorder:OutlineInputBorder(
                    borderRadius: BorderRadius.circular(1000),
                    borderSide: BorderSide(width: 1,color:AppColors.green)
                ),
                errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(1000),
                    borderSide: BorderSide(width: 1,color:AppColors.green)
                ),
                focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(1000),
                    borderSide: BorderSide(width: 1,color:AppColors.green)
                ),
                focusedErrorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(1000),
                    borderSide: BorderSide(width: 1,color:AppColors.green)
                ),
              ),
            ),
          ),
          SizedBox(width: 16),
          IconButton(onPressed: (){},style: IconButton.styleFrom(
            backgroundColor:AppColors.green,
            foregroundColor:AppColors.white,
            padding: EdgeInsets.all(16),
          ),
              icon: Icon(Icons.mic,color: AppColors.white,
              ))
        ],
      ),

    );
  }
}
