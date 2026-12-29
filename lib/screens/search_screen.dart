import 'package:flutter/material.dart';
class SearchScreen extends StatefulWidget {const SearchScreen({super.key});@override State<SearchScreen> createState()=>_SearchScreenState();}
class _SearchScreenState extends State<SearchScreen>{
 final c=TextEditingController();
 final users=['vibra_creator','daily_vibes','creative_world','abd_creator'];
 @override void dispose(){c.dispose();super.dispose();}
 @override Widget build(BuildContext context){final results=users.where((u)=>u.contains(c.text.toLowerCase())).toList();return SafeArea(child:Padding(padding:const EdgeInsets.all(18),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
 const SizedBox(height:14),const Text('اكتشف',style:TextStyle(fontSize:26,fontWeight:FontWeight.bold)),const SizedBox(height:18),
 TextField(controller:c,onChanged:(_)=>setState((){}),decoration:InputDecoration(hintText:'ابحث عن مستخدم...',prefixIcon:const Icon(Icons.search),filled:true,fillColor:const Color(0xFF191919),border:OutlineInputBorder(borderRadius:BorderRadius.circular(16),borderSide:BorderSide.none))),
 const SizedBox(height:18),const Text('حسابات مقترحة',style:TextStyle(fontWeight:FontWeight.bold)),
 Expanded(child:ListView(children:results.map((u)=>ListTile(leading:const CircleAvatar(backgroundColor:Color(0xFFB7FF35),child:Icon(Icons.person,color:Colors.black)),title:Text('@$u'),trailing:const Icon(Icons.chevron_right))).toList()))
 ])));}
}
