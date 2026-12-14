import 'package:flutter/services.dart';
import 'model.dart';
DateTime reminderTime(Record a) => dateOf(a).subtract(const Duration(minutes:30));
bool canSchedule(Record a, DateTime now) => a['reminder']==true && a['done']!=true && reminderTime(a).isAfter(now);
class Reminders {
 static const channel=MethodChannel('campuslife/reminders');
 static Future<void> cancel(int id) async {try{await channel.invokeMethod<void>('cancel',{'id':id});} on PlatformException { } on MissingPluginException { }}
 static Future<bool> sync(Record a) async { final id=a['id'] as int; await cancel(id); if(!canSchedule(a,DateTime.now())) return false; try{return await channel.invokeMethod<bool>('schedule',{'id':id,'title':a['title'],'time':reminderTime(a).millisecondsSinceEpoch}) ?? false;} on PlatformException{return false;} on MissingPluginException{return false;} }
}
