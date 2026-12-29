import 'package:flutter/material.dart';
class InboxScreen extends StatelessWidget {const InboxScreen({super.key});@override Widget build(BuildContext context)=>SafeArea(child:Padding(padding:const EdgeInsets.all(18),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
 const SizedBox(height:14),const Text('الرسائل',style:TextStyle(fontSize:26,fontWeight:FontWeight.bold)),const SizedBox(height:20),
 const Center(child:Padding(padding:EdgeInsets.only(top:100),child:Column(children:[Icon(Icons.chat_bubble_outline,size:64,color:Color(0xFFB7FF35)),SizedBox(height:16),Text('رسائلك الخاصة تظهر هنا',style:TextStyle(fontSize:17,fontWeight:FontWeight.bold)),SizedBox(height:8),Text('ستعمل المحادثات بعد ربط Firebase Authentication و Cloud Firestore.',textAlign:TextAlign.center,style:TextStyle(color:Colors.white54))])))
 ])));}
}
