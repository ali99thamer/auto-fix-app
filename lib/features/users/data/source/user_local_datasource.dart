import 'package:car_fix_app/core/errors/exception.dart';
import 'package:car_fix_app/features/auth/data/model/user_local_model.dart';
import 'package:car_fix_app/features/auth/data/model/user_model.dart';
import 'package:flutter/foundation.dart';
import 'package:isar_community/isar.dart';

import '../../../../core/enums/user_role.dart';

abstract class UserLocalDataSource {
  Future<void> cacheAllUsers(List<UserModel> users);
  Future<List<UserModel>> getAllUsers({int? page, int? limit});

  Future<void> cacheCustomers(List<UserModel> users);
  Future<void> cacheEngineers(List<UserModel> users);
  Future<void> cacheTechnicians(List<UserModel> users);

  Future<List<UserModel>> getCustomers();
  Future<List<UserModel>> getEngineers();
  Future<List<UserModel>> getTechnicians();

  Future<void> cacheMe(UserModel user);
  Future<UserModel> getMe();

  Future<void> clearAll();
}

class UserLocalDataSourceImp implements UserLocalDataSource {
  final Isar isar;

  UserLocalDataSourceImp({required this.isar});

  Future<void> _putUsers(List<UserModel> users) async {
    if (users.isEmpty) return;

    await isar.writeTxn(() async {
      final List<UserLocalModel> modelsToPut = [];
      for (var user in users) {
        final existingUser = await isar.userLocalModels
            .filter()
            .emailEqualTo(user.email)
            .findFirst();

        final local = UserLocalModel.fromModel(user);
        if (existingUser != null) {
          local.id = existingUser.id;
        }

        modelsToPut.add(local);
      }
      await isar.userLocalModels.putAll(modelsToPut);
    });
  }

  Future<List<UserModel>> _getByRole(UserRole role) async {
    final result = await isar.userLocalModels
        .filter()
        .roleEqualTo(role)
        .findAll();

    if (result.isEmpty) throw const EmptyCacheException();

    return _computeProcessing(result);
  }

  Future<List<UserModel>> _computeProcessing(
    List<UserLocalModel> result,
  ) async {
    if (result.length > 10) {
      return await compute(_parseLocalUsers, result);
    }
    return result.map((e) => e.toModel()).toList();
  }

  static List<UserModel> _parseLocalUsers(List<UserLocalModel> locals) {
    return locals.map((e) => e.toModel()).toList();
  }

  @override
  Future<void> cacheAllUsers(List<UserModel> users) => _putUsers(users);

  @override
  Future<List<UserModel>> getAllUsers({int? page, int? limit}) async {
    if (page == null || limit == null) {
      final result = await isar.userLocalModels.where().findAll();
      if (result.isEmpty) throw const EmptyCacheException();
      return _computeProcessing(result);
    }

    final offset = (page - 1) * limit;
    final result = await isar.userLocalModels
        .where()
        .offset(offset)
        .limit(limit)
        .findAll();

    if (result.isEmpty) throw const EmptyCacheException();

    return _computeProcessing(result);
  }

  @override
  Future<void> cacheCustomers(List<UserModel> users) => _putUsers(users);

  @override
  Future<void> cacheEngineers(List<UserModel> users) => _putUsers(users);

  @override
  Future<void> cacheTechnicians(List<UserModel> users) => _putUsers(users);

  @override
  Future<List<UserModel>> getCustomers() => _getByRole(UserRole.customer);

  @override
  Future<List<UserModel>> getEngineers() => _getByRole(UserRole.engineer);

  @override
  Future<List<UserModel>> getTechnicians() => _getByRole(UserRole.technician);

  @override
  Future<void> cacheMe(UserModel user) async {
    await _putUsers([user]);
  }

  @override
  Future<UserModel> getMe() async {
    final user = await isar.userLocalModels.where().findFirst();
    if (user == null) throw const EmptyCacheException();
    return user.toModel();
  }

  @override
  Future<void> clearAll() async {
    await isar.writeTxn(() => isar.userLocalModels.clear());
  }
}
