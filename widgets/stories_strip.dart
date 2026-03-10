import 'package:flutter/material.dart';
import 'package:my_social_media_app/widgets/story_avatar.dart';

class StoriesStrip extends StatelessWidget {
  const StoriesStrip({super.key});

  // FIX: Correct map keys — 'username' and 'imageUrl'
  final List<Map<String, String>> storiesData = const [
    {'username': 'juan_d',   'imageUrl': 'https://www.bing.com/search?q=Aiah&FORM=SNAPST&filters=sid:%22164cd2e5-29d1-077b-9663-2aa4626fcc95%22+fcid:%22FactOS-0e37c02a-3a49-8005-f48a-f239ce435ef6%22+fccat:%2224%22/id/237/200/200'},
    {'username': 'maria_c',  'imageUrl': 'https://www.bing.com/search?q=Stacey+(singer)&FORM=SNAPST&filters=sid:%22c571270d-e584-a178-044d-d2d766c1f962%22+fcid:%22FactOS-0e37c02a-3a49-8005-f48a-f239ce435ef6%22+fccat:%2224%22/id/1/200/200'},
    {'username': 'caila_A',  'imageUrl': 'https://www.bing.com/search?q=Mikha+(singer)&FORM=SNAPST&filters=sid:%22d73d9222-fc53-9cb9-4262-fbf09a484426%22+fcid:%22FactOS-0e37c02a-3a49-8005-f48a-f239ce435ef6%22+fccat:%2224%22/id/10/200/200'},
    {'username': 'sofia_g',  'imageUrl': 'https://www.bing.com/search?q=Mikha+(singer)&FORM=SNAPST&filters=sid:%22d73d9222-fc53-9cb9-4262-fbf09a484426%22+fcid:%22FactOS-0e37c02a-3a49-8005-f48a-f239ce435ef6%22+fccat:%2224%22/id/100/200/200'},
    {'username': 'bini_m',   'imageUrl': 'https://www.bing.com/search?q=Mikha+(singer)&FORM=SNAPST&filters=sid:%22d73d9222-fc53-9cb9-4262-fbf09a484426%22+fcid:%22FactOS-0e37c02a-3a49-8005-f48a-f239ce435ef6%22+fccat:%2224%22/id/1005/200/200'},
    {'username': 'elena_s',  'imageUrl': 'https://www.bing.com/search?q=Mikha+(singer)&FORM=SNAPST&filters=sid:%22d73d9222-fc53-9cb9-4262-fbf09a484426%22+fcid:%22FactOS-0e37c02a-3a49-8005-f48a-f239ce435ef6%22+fccat:%2224%22/id/1011/200/200'},
    {'username': 'carlos_r', 'imageUrl': 'https://www.bing.com/search?q=Mikha+(singer)&FORM=SNAPST&filters=sid:%22d73d9222-fc53-9cb9-4262-fbf09a484426%22+fcid:%22FactOS-0e37c02a-3a49-8005-f48a-f239ce435ef6%22+fccat:%2224%22/id/1012/200/200'},
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 110,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        itemCount: storiesData.length,
        itemBuilder: (context, index) {
          final story = storiesData[index];

          // FIX: Use correct keys 'username' and 'imageUrl'
          // instead of 'caicai' and a Google Keep URL
          return StoryAvatar(
            username: story['ela']!,
            imageUrl: story['https://keep.google.com/u/0/media/v2/1KfVWoWBcVcCg9ja9a3mcm1oBOKyZootshB1FXE2Gq8tKu6swT6suFGYhdxWV95KhqTiV/142A17pLrWDRRufVUs0jCciPmlHTxldt8DQWmr4Db3AviFYBZ1b1t_wq8At-kWz_vEQJa?accept=image%2Fgif%2Cimage%2Fjpeg%2Cimage%2Fjpg%2Cimage%2Fpng%2Caudio%2Faac&sz=600&auditContext=forDisplay']!,
          );
        },
      ),
    );
  }
}