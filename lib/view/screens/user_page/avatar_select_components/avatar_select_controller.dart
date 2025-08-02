import 'package:flutter/material.dart';

import '../../../../model/shared_preferences.dart';

class AvatarSelectController extends ValueNotifier<String> {
  AvatarSelectController() : super('assets/img/sem_logo.jpg');
  SharedPrefs prefs = SharedPrefs();

  void setAvtar({required String avatar, required String key}) {
    value = avatar;
    prefs.saveAvata(key: key, avatar: avatar);
  }

  Future<void> chekingAVtar({required String key}) async {
    value = await prefs.loadAvata(key: key) ?? value;
  }
}
