import 'dart:developer';
import 'dart:io';

import 'package:http/http.dart' as http;

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:path_provider/path_provider.dart';

import '../../model/media_audio_model.dart';
import '../../repositories/media_list_repository.dart';

part 'media_download_state.dart';

class MediaDownloadCubit extends Cubit<MediaDownloadState> {

  MediaDownloadCubit({
    required MediaAudioModel model,
    required MediaListRepository repository
  }) : _repository = repository, _model = model, super(
    model.filePath == null
        ? MediaDownloadInitial()
        : MediaDownloadFinished(),
  );
  
  final MediaAudioModel _model;
  final MediaListRepository _repository;
  
  Future<void> download() async {
    if (_model.url != null) {
      final url = _model.url!;
      final filename = _model.title.replaceAll(" ", "");
      log("[download] $url, filename $filename");

      emit(MediaDownloading());
      try {
        final response = await http.get(Uri.parse(url));
        if (response.statusCode == 200) {
          final temp = await getApplicationDocumentsDirectory();
          final file = File('${temp.path}/$filename.mp3');
          await file.writeAsBytes(response.bodyBytes);
          log("[download] ${file.path}");
          final updateModel = _model.rebuild((e) => e
            ..fileName = filename
            ..filePath = file.path,
          );
          await _repository.update(updateModel);
          emit(MediaDownloadFinished());
        }
      } catch (err) {
        log("[download] err $err");
        emit(MediaDownloadFailed());
      }
    }
  }
}
