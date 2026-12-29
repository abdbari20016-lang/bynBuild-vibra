import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import '../models/vibra_video.dart';

class FeedScreen extends StatefulWidget {
  const FeedScreen({super.key});
  @override
  State<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends State<FeedScreen> {
  final List<VibraVideo> videos = [
    VibraVideo(id:'1', username:'vibra_creator', caption:'مرحباً بك في Vibra ✨ شارك لحظاتك مع العالم.', url:'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4', likes:128, comments:16),
    VibraVideo(id:'2', username:'daily_vibes', caption:'مساحة للإبداع والفيديوهات القصيرة 💚', url:'https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4', likes:84, comments:9),
  ];
  final PageController controller = PageController();
  @override
  void dispose(){ controller.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Stack(children: [
      PageView.builder(
        controller: controller,
        scrollDirection: Axis.vertical,
        itemCount: videos.length,
        itemBuilder: (_, i) => VideoTile(video: videos[i], onChanged: () => setState((){})),
      ),
      Positioned(top: 48,left: 0,right: 0,child: Center(child: Row(mainAxisSize: MainAxisSize.min,children:[
        const Text('VIBRA',style: TextStyle(fontSize:22,fontWeight:FontWeight.w900,letterSpacing:3)),
        const SizedBox(width:6), Container(width:7,height:7,decoration:const BoxDecoration(color:Color(0xFFB7FF35),shape:BoxShape.circle))
      ]))),
    ]);
  }
}

class VideoTile extends StatefulWidget {
  const VideoTile({super.key, required this.video, required this.onChanged});
  final VibraVideo video;
  final VoidCallback onChanged;
  @override
  State<VideoTile> createState()=>_VideoTileState();
}
class _VideoTileState extends State<VideoTile>{
  VideoPlayerController? player;
  bool failed=false;
  @override
  void initState(){super.initState(); _init();}
  Future<void> _init() async {
    try {
      final p=VideoPlayerController.networkUrl(Uri.parse(widget.video.url));
      await p.initialize();
      await p.setLooping(true);
      await p.play();
      if(mounted) setState(()=>player=p); else p.dispose();
    } catch (_) { if(mounted) setState(()=>failed=true); }
  }
  @override
  void dispose(){player?.dispose();super.dispose();}
  @override
  Widget build(BuildContext context){
    final p=player;
    return Stack(fit:StackFit.expand,children:[
      Container(decoration:const BoxDecoration(gradient:LinearGradient(begin:Alignment.topLeft,end:Alignment.bottomRight,colors:[Color(0xFF202820),Color(0xFF090909),Color(0xFF252525)]))),
      if(p!=null && p.value.isInitialized) GestureDetector(onTap:(){setState(()=>p.value.isPlaying?p.pause():p.play());},child: FittedBox(fit:BoxFit.cover,child:SizedBox(width:p.value.size.width,height:p.value.size.height,child:VideoPlayer(p))))
      else Center(child: failed ? const Icon(Icons.movie_creation_outlined,size:70,color:Colors.white38) : const CircularProgressIndicator(color:Color(0xFFB7FF35))),
      Positioned(bottom:28,left:16,right:82,child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        Text('@${widget.video.username}',style:const TextStyle(fontWeight:FontWeight.bold,fontSize:17)),
        const SizedBox(height:8),Text(widget.video.caption,style:const TextStyle(fontSize:14)),
        const SizedBox(height:10),const Row(children:[Icon(Icons.music_note,size:16),SizedBox(width:5),Text('الصوت الأصلي - Vibra',style:TextStyle(fontSize:12))])
      ])),
      Positioned(right:12,bottom:90,child:Column(children:[
        const CircleAvatar(radius:23,backgroundColor:Color(0xFFB7FF35),child:Icon(Icons.person,color:Colors.black)),
        const SizedBox(height:22),
        IconButton(onPressed:(){setState((){widget.video.liked=!widget.video.liked;widget.video.likes+=widget.video.liked?1:-1;});widget.onChanged();},icon:Icon(widget.video.liked?Icons.favorite:Icons.favorite_border,color:widget.video.liked?Colors.red:Colors.white,size:32)),
        Text('${widget.video.likes}'),
        const SizedBox(height:14),
        IconButton(onPressed:()=>showModalBottomSheet(context:context,backgroundColor:const Color(0xFF171717),builder:(_)=>Padding(padding:const EdgeInsets.all(24),child:Column(mainAxisSize:MainAxisSize.min,children:[const Text('التعليقات',style:TextStyle(fontSize:20,fontWeight:FontWeight.bold)),const SizedBox(height:20),const Text('لا توجد تعليقات بعد. كن أول من يعلّق!'),const SizedBox(height:24)]))),icon:const Icon(Icons.mode_comment_outlined,size:30)),
        Text('${widget.video.comments}'),
        const SizedBox(height:14),IconButton(onPressed:()=>ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('ميزة المشاركة ستضاف عند ربط التطبيق بالخادم.'))),icon:const Icon(Icons.share_outlined,size:29)),
      ])),
    ]);
  }
}
