import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../core/bloc/media_list/media_list_cubit.dart';
import '../core/repositories/media_list_repository.dart';
import '../core/views/media_audio_list_ui.dart';

class HomePage extends StatelessWidget {

  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider<MediaListRepository>(
      create: (_) => MediaListRepository(),
      child: _HomePage(),
    );
  }
}

class _HomePage extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return BlocProvider<MediaListCubit>(
      create: (_) => MediaListCubit(context.read<MediaListRepository>())
        ..listen()
        ..getPageData(),
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            "FUNDAY",
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.w900),
          ),
          elevation: 2,
          backgroundColor: Colors.white,
          shadowColor: Colors.black,
        ),
        body: MediaAudioListUI(),
      ),
    );
  }
}