import 'package:flutter/material.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';
import 'package:sumeeb_chat/pages/splash-screen/splashscreen.dart';
import 'package:sumeeb_chat/services/stream_service.dart';
import 'package:sumeeb_chat/styles/color_schemes.dart';

class MyApp extends StatelessWidget {
  final StreamService streamService;
  const MyApp({super.key, required this.streamService});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorScheme: myColorScheme),
      builder: (context, child) {
        // print(
        //   "########### ${widget.streamService} #################>>>>>>>>>>>",
        // );
        return StreamChat(client: streamService.client, child: child);
      },
      home: SplashScreen(streamService: streamService),
    );
  }
}
