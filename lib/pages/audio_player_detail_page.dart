import 'dart:developer';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../core/bloc/value_notifier_cubit/audio_is_playing_cubit.dart';
import '../core/model/media_audio_model.dart';
import '../core/views/appbar_ui.dart';

class AudioPlayerDetailPage extends StatefulWidget {

  const AudioPlayerDetailPage({super.key, required this.model});

  final MediaAudioModel model;

  @override
  State<AudioPlayerDetailPage> createState() => _AudioPlayerDetailState();
}

class _AudioPlayerDetailState extends State<AudioPlayerDetailPage> {

  late final AudioPlayer player;

  @override
  void initState() {
    super.initState();

    player = AudioPlayer();
    player.setReleaseMode(ReleaseMode.stop);

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await player.setVolume(1);
      await player.setSource(DeviceFileSource("${widget.model.filePath}"));
    });

    player.onPlayerStateChanged.listen((PlayerState state) {
      if (state == PlayerState.completed) {
        if (mounted) {
          context.read<AudioIsPlayingCubit>().change(PlayerState.completed);
        }
      }
    });
  }

  @override
  void dispose() {
    player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: funDayAppBar(context: context, showLeading: true),
      body: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              if (widget.model.fileName != null)
                Text(
                  widget.model.fileName!,
                  style: TextStyle(
                    fontSize: 36,
                  ),
                ),
              SizedBox(height: 20),
              if (widget.model.filePath != null)
                BlocBuilder<AudioIsPlayingCubit, PlayerState>(
                  builder: (_, state) => Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.grey.shade200,
                    ),
                    child: InkWell(
                      onTap: () async {
                        if (state == PlayerState.stopped || state == PlayerState.completed || state == PlayerState.paused) {
                          player.resume();
                          if (mounted) {
                            context.read<AudioIsPlayingCubit>().change(PlayerState.playing);
                          }
                        }
                        if (state == PlayerState.playing) {
                          player.pause();
                          if (mounted) {
                            context.read<AudioIsPlayingCubit>().change(PlayerState.paused);
                          }
                        }
                      },
                      child: Icon(
                        state == PlayerState.playing
                            ? Icons.stop
                            : Icons.play_arrow,
                        size: 40,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}