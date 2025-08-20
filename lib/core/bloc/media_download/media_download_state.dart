part of 'media_download_cubit.dart';

sealed class MediaDownloadState extends Equatable {
  const MediaDownloadState();
  @override
  List<Object> get props => [];
}

final class MediaDownloadInitial extends MediaDownloadState {
  const MediaDownloadInitial();
}

final class MediaDownloading extends MediaDownloadState {
  const MediaDownloading();
}

final class MediaDownloadFinished extends MediaDownloadState {
  const MediaDownloadFinished();
}

final class MediaDownloadFailed extends MediaDownloadState {
  const MediaDownloadFailed();
}