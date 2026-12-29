import 'package:flutter/material.dart';
class ProfileScreen extends StatelessWidget {const ProfileScreen({super.key});@override Widget build(BuildContext context)=>SafeArea(child:Padding(padding:const EdgeInsets.all(20),child:Column(children:[
 const SizedBox(height:20),const CircleAvatar(radius:45,backgroundColor:Color(0xFFB7FF35),child:Icon(Icons.person,size:48,color:Colors.black)),const SizedBox(height:12),
 const Text('@your_username',style:TextStyle(fontSize:21,fontWeight:FontWeight.bold)),const SizedBox(height:6),const Text('انضم إلى مجتمع Vibra',style:TextStyle(color:Colors.white60)),
 const SizedBox(height:25),const Row(mainAxisAlignment:MainAxisAlignment.spaceEvenly,children:[_Stat(value:'0',label:'متابعون'),_Stat(value:'0',label:'أتابع'),_Stat(value:'0',label:'إعجابات')]),
 const SizedBox(height:28),SizedBox(width:double.infinity,child:OutlinedButton(onPressed:()=>ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('تسجيل الحساب يحتاج إعداد Firebase Authentication.'))),child:const Text('تسجيل الدخول / إنشاء حساب'))),
 const SizedBox(height:20),const Expanded(child:Center(child:Text('لا توجد فيديوهات منشورة بعد',style:TextStyle(color:Colors.white54))))
 ])));}
}
class _Stat extends StatelessWidget{const _Stat({required this.value,required this.label});final String value,label;@override Widget build(BuildContext context)=>Column(children:[Text(value,style:const TextStyle(fontWeight:FontWeight.bold,fontSize:19)),Text(label,style:const TextStyle(color:Colors.white54))]);}
