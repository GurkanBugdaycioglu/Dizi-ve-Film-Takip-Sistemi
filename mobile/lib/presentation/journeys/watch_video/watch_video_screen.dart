import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

import '../../../common/constants/size_constants.dart';
import '../../../common/constants/translation_constants.dart';
import '../../../common/extensions/size_extensions.dart';
import '../../../common/extensions/string_extensions.dart';
import '../../../domain/entities/video_entity.dart';
import 'watch_video_arguments.dart';

class WatchVideoScreen extends StatefulWidget {
  final WatchVideoArguments watchVideoArguments;
  const WatchVideoScreen({super.key, required this.watchVideoArguments});

  @override
  _WatchVideoScreenState createState() => _WatchVideoScreenState();
}

class _WatchVideoScreenState extends State<WatchVideoScreen> {
  late List<VideoEntity> _videos;
  YoutubePlayerController? _controller;

  @override
  void initState() {
    super.initState();
    _videos = widget.watchVideoArguments.videos;
    if (_videos.isEmpty) {
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => Navigator.pop(context),
      );
      return;
    }
    _controller = YoutubePlayerController(
      initialVideoId: _videos[0].key,
      flags: const YoutubePlayerFlags(autoPlay: true, mute: true),
    );
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = _controller;
    return Scaffold(
      appBar: AppBar(
        title: Text(TranslationConstants.watchTrailers.t(context)),
      ),
      body: controller == null
          ? const SizedBox.shrink()
          : YoutubePlayerBuilder(
              player: YoutubePlayer(controller: controller),
              builder: (context, player) {
                return Column(
                  children: [
                    player,
                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                            for (int i = 0; i < _videos.length; i++)
                              Container(
                                height: Sizes.p60.h,
                                padding: EdgeInsets.symmetric(
                                  vertical: Sizes.p8.h,
                                ),
                                child: Row(
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        controller.load(_videos[i].key);
                                      },
                                      child: CachedNetworkImage(
                                        width: Sizes.p200.w,
                                        imageUrl: YoutubePlayer.getThumbnail(
                                          videoId: _videos[i].key,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Padding(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: Sizes.p8.w,
                                        ),
                                        child: Text(
                                          _videos[i].title,
                                          style: Theme.of(
                                            context,
                                          ).textTheme.titleMedium,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
    );
  }
}
