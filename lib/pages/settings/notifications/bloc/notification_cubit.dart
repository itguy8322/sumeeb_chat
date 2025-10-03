import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isar/isar.dart';
import 'package:sumeeb_chat/data/isar-models/app-settings/iapp_settings.dart';

class NotificationsPreferenceCubit extends Cubit<bool> {
  final Isar isar;
  NotificationsPreferenceCubit(this.isar) : super(false);

  void toggleNotification(bool newMode) async {
    emit(newMode);
    final appSettings = await isar.iappSettings.where().findFirst();
    if (appSettings != null) {
      appSettings.enableNotification = newMode;
      await isar.writeTxn(() async {
        await isar.iappSettings.put(appSettings);
      });
    }
  }

  void loadNotificationPreference() async {
    // Isar isar = locator<ISarService>().instance;
    final appSettings = await isar.iappSettings
        .where()
        .findFirst(); // Assuming you created a method to get the box for DarkModePreference
    if (appSettings != null) {
      emit(appSettings.enableNotification ?? false);
    } else {
      emit(false);
    }
  }
}
