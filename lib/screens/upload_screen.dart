import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';

class UploadScreen extends StatefulWidget {
 const UploadScreen({super.key});
 @override State<UploadScreen> createState()=>_UploadScreenState();
}
class _UploadScreenState extends State<UploadScreen>{
 final picker=ImagePicker();
 XFile? selected;
 VideoPlayerController? player;
 bool uploading=false;
 Future<void> choose() async {
  final file=await picker.pickVideo(source:ImageSource.gallery,maxDuration:const Duration(minutes:3));
  if(file==null)return;
  await player?.dispose();
  final p=VideoPlayerController.file(File(file.path));
  await p.initialize();
  await p.setLooping(true);
  if(!mounted){p.dispose();return;}
  setState(()=>selected=file);
  player=p;
  p.play();
 }
 @override void dispose(){player?.dispose();super.dispose();}
 @override Widget build(BuildContext context)=>SafeArea(child:Padding(padding:const EdgeInsets.all(20),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
  const SizedBox(height:12),const Text('إنشاء فيديو',style:TextStyle(fontSize:26,fontWeight:FontWeight.bold)),
  const SizedBox(height:8),const Text('اختر مقطعاً من جهازك لمعاينته.',style:TextStyle(color:Colors.white60)),
  const SizedBox(height:24),
  Expanded(child:GestureDetector(onTap:choose,child:Container(width:double.infinity,decoration:BoxDecoration(color:const Color(0xFF171717),borderRadius:BorderRadius.circular(24),border:Border.all(color:const Color(0xFF343434))),child:selected==null?const Column(mainAxisAlignment:MainAxisAlignment.center,children:[Icon(Icons.add_circle_outline,size:64,color:Color(0xFFB7FF35)),SizedBox(height:12),Text('اضغط لاختيار فيديو')]):ClipRRect(borderRadius:BorderRadius.circular(24),child:player!=null?AspectRatio(aspectRatio:player!.value.aspectRatio,child:VideoPlayer(player!)):const Center(child:CircularProgressIndicator()))))),
  const SizedBox(height:18),
  SizedBox(width:double.infinity,child:FilledButton.icon(onPressed:selected==null?choose:()=>ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('تمت المعاينة محلياً. النشر العام يحتاج ربط Firebase Storage وقاعدة البيانات.'))),icon:const Icon(Icons.cloud_upload_outlined),label:Text(selected==null?'اختيار فيديو':'نشر الفيديو (يتطلب إعداد الخادم)'),style:FilledButton.styleFrom(backgroundColor:const Color(0xFFB7FF35),foregroundColor:Colors.black,padding:const EdgeInsets.all(16)))),
  const SizedBox(height:10),const Text('ملاحظة: هذه النسخة تعرض الفيديو المختار على جهازك فقط ولا ترفعه إلى مستخدمين آخرين.',style:TextStyle(color:Colors.white54,fontSize:12))
 ])));
}
