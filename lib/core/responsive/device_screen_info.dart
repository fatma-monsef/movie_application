
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
class DeviceScreenInfo {
   
   static final MediaQueryData _mediaQueryData=MediaQueryData.fromView(
    WidgetsBinding.instance.platformDispatcher.views.first,

   );

   static double screenHeight()=>_mediaQueryData.size.height;
   static double heightPerThousnd()=>_mediaQueryData.size.height/1000;
   static double screenWeight()=>_mediaQueryData.size.height;
   static double WeightPerThousnd()=>_mediaQueryData.size.height/500;
   static double textCal() => _mediaQueryData.size.shortestSide/500;

}