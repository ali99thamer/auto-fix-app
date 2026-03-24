part of 'image_cubit.dart';

abstract class ImageState extends Equatable {
  const ImageState();

  @override
  List<Object> get props => [];
}

class ImageInitial extends ImageState {}

class ImageLoading extends ImageState {}

class ImageSuccess extends ImageState {
  final File file;
  const ImageSuccess(this.file);
}

class ImageError extends ImageState {
  final String message;
  ImageError(this.message);
}
