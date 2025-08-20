import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/media_list/media_list_cubit.dart';
import '../model/media_audio_model.dart';
import 'audio_player_item_ui.dart';

class MediaAudioListUI extends StatefulWidget {

  const MediaAudioListUI({super.key});

  @override
  State<MediaAudioListUI> createState() => _MediaAudioListState();
}

class _MediaAudioListState extends State<MediaAudioListUI> {

  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_isBottom) {
      log("is bottom!");
      context.read<MediaListCubit>().getPageData();
    }
  }

  bool get _isBottom {
    if (!_scrollController.hasClients) return false;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;
    return currentScroll >= (maxScroll * 0.9);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MediaListCubit, MediaListState>(
      builder: (context, state) {
        switch (state) {
          case MediaListInitialState _:
            return const Center(child: CircularProgressIndicator());
          case MediaListDataState _:
            if (state.values.isEmpty) {
              return const Center(
                child: Text("No Data"),
              );
            }
            return ListView.builder(
              controller: _scrollController,
              itemBuilder: (_, int index) {
                final MediaAudioModel model = state.values[index];

                return AudioPlayerItemUI(
                  title: model.title,
                  url: model.url,
                  path: model.filePath,
                  datetime: model.modifiedDate,
                );
              },
              itemCount: state.values.length,
            );
        }
      },
    );
  }

}