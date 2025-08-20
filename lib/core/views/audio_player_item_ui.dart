import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../utils/format_util.dart';
import '../bloc/media_download/media_download_cubit.dart';
import '../model/media_audio_model.dart';
import '../repositories/media_list_repository.dart';


class AudioPlayerItemUI extends StatelessWidget {

  final MediaAudioModel model;

  const AudioPlayerItemUI({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<MediaDownloadCubit>(
      create: (_) => MediaDownloadCubit(model: model, repository: context.read<MediaListRepository>()),
      child: AudioPlayerItem(model: model),
    );
  }
}


class AudioPlayerItem extends StatefulWidget {

  final MediaAudioModel model;

  const AudioPlayerItem({super.key, required this.model});

  @override
  State<AudioPlayerItem> createState() => _AudioPlayerItemState();
}

class _AudioPlayerItemState extends State<AudioPlayerItem> {

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 25, horizontal: 20),
      decoration: BoxDecoration(
        border: BoxBorder.fromLTRB(
          bottom: BorderSide(width: 1),
        ),
      ),
      child: Column(
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Expanded(
                child: Text(
                  widget.model.title,
                  style: TextStyle(fontSize: 18),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 25, vertical: 3),
                decoration: BoxDecoration(
                  border: Border.all(width: 0.8),
                  borderRadius: BorderRadius.all(Radius.circular(5)),
                ),
                child: BlocBuilder<MediaDownloadCubit, MediaDownloadState>(
                  builder: (_, state) {
                    switch (state) {
                      case MediaDownloadInitial _:
                      case MediaDownloadFailed _:
                        return InkWell(
                          onTap: () async => await context.read<MediaDownloadCubit>().download(),
                          child: Row(
                            children: <Widget>[
                              Icon(Icons.file_download_outlined),
                              Text("下載")
                            ],
                          ),
                        );
                      case MediaDownloading _:
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: <Widget>[
                            Text("下載中...")
                          ],
                        );
                      case MediaDownloadFinished _:
                        return InkWell(
                          onTap: () => context.push("/audio_player", extra: widget.model),
                          child: Row(
                            children: <Widget>[
                              Icon(Icons.play_arrow_sharp),
                              Text("播放"),
                            ],
                          ),
                        );
                    }
                  },
                ),
              )
            ],
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: <Widget>[
              if (widget.model.modifiedDate != null)
                Text(timeFormatter.format(DateTime.parse(widget.model.modifiedDate!))),
            ],
          )
        ],
      ),
    );
  }
}
