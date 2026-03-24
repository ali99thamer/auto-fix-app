import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../enums/service_type.dart';

part 'image_state.dart';

class ImageCubit extends Cubit<ImageState> {
  ImageCubit() : super(ImageInitial());

  Future<void> uploadImage(File file) async {
    emit(ImageLoading());
    try {
      if (file == null) {
        emit(ImageError('No file selected'));
        return;
      }
      emit(ImageSuccess(file));
    } catch (e) {
      emit(ImageError(e.toString()));
    }
  }

  void clearImage() {
    emit(ImageInitial());
  }
}

class ServiceFormCubit extends Cubit<ServiceType?> {
  ServiceFormCubit(ServiceType? initial) : super(initial);

  void changeCategory(ServiceType? type) {
    emit(type);
  }
}
