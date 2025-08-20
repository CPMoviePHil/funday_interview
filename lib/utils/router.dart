import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../pages/home_page.dart';
import '../core/bloc/value_notifier_cubit/audio_is_playing_cubit.dart';
import '../core/model/media_audio_model.dart';
import '../pages/audio_player_detail_page.dart';

final GoRouter goRouter = GoRouter(
  routes: <RouteBase>[
    GoRoute(
      path: "/",
      builder: (_, GoRouterState state) => const HomePage(),
    ),
    GoRoute(
      path: "/audio_player",
      builder: (context, state) {
        final extra = state.extra as MediaAudioModel;

        return BlocProvider<AudioIsPlayingCubit>(
          create: (_) => AudioIsPlayingCubit(PlayerState.stopped),
          child: AudioPlayerDetailPage(model: extra),
        );
      },
    ),
  ],
);