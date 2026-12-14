import 'package:flutter_test/flutter_test.dart';
import 'package:campuslife/model.dart';
import 'package:campuslife/reminders.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main(){
 Record session(int id,int day,int start,int end)=>{'id':id,'day':day,'start':start,'end':end};
 final original=session(1,0,480,600);
 test('partial overlap and containment',(){expect(conflicts(session(2,0,540,660),[original]),hasLength(1));expect(conflicts(session(3,0,500,550),[original]),hasLength(1));expect(conflicts(session(4,0,400,700),[original]),hasLength(1));});
 test('adjacent, different day and same session do not conflict',(){expect(conflicts(session(2,0,600,700),[original]),isEmpty);expect(conflicts(session(2,1,480,600),[original]),isEmpty);expect(conflicts(session(1,0,490,590),[original]),isEmpty);});
 test('input validation',(){expect(validRange(500,500),false);expect(validRange(600,500),false);expect(validRange(500,600),true);expect(requiredText(' '),isNotNull);expect(validCredits('7'),isNotNull);expect(validCredits('3'),isNull);});
 test('shared views and persistence after reload',()async{SharedPreferences.setMockInitialValues({});final prefs=await SharedPreferences.getInstance();final now=DateTime(2026,12,13,9);final store=CampusStore(prefs:prefs,now:now);final date=now.add(const Duration(days:1));await store.put('activities',{'id':200,'course':1,'kind':'assignment','title':'New test','date':date.toIso8601String()});expect(store.forCourse(1).any((a)=>a['id']==200),true);expect(store.onDay(date).any((a)=>a['id']==200),true);expect(store.upcoming(now).any((a)=>a['id']==200),true);final reopened=CampusStore(prefs:prefs);expect(reopened.activities.any((a)=>a['id']==200),true);await reopened.remove('courses',1);expect(reopened.activities.any((a)=>a['course']==1),false);});
 test('extended date overrides initial date and status',(){final now=DateTime(2026,12,13);final a={'date':now.subtract(const Duration(days:1)).toIso8601String(),'extended':now.add(const Duration(days:1)).toIso8601String()};expect(dateOf(a),now.add(const Duration(days:1)));expect(status(a,now),'تمدید شده');});
 test('reminder eligibility and cancellation rule',(){final now=DateTime(2026,12,13,10);final a={'date':now.add(const Duration(hours:1)).toIso8601String(),'reminder':true};expect(reminderTime(a),now.add(const Duration(minutes:30)));expect(canSchedule(a,now),true);expect(canSchedule({...a,'done':true},now),false);expect(canSchedule({...a,'reminder':false},now),false);expect(canSchedule(a,now.add(const Duration(minutes:31))),false);});
}
