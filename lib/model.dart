import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

typedef Record = Map<String, dynamic>;
const kinds = ['assignment', 'project', 'midterm', 'final', 'quiz', 'event'];
const kindNames = {'assignment':'تکلیف','project':'پروژه','midterm':'میان‌ترم','final':'پایان‌ترم','quiz':'کوییز','event':'رویداد'};
const days = ['شنبه','یکشنبه','دوشنبه','سه‌شنبه','چهارشنبه','پنجشنبه','جمعه'];
const categories = ['دانشگاهی','کارگاه','سمینار','فرهنگی','ورزشی','شخصی','سایر'];
int weekDay(DateTime d) => (d.weekday + 1) % 7;
DateTime dateOf(Record r) => DateTime.parse((r['extended'] ?? r['date']) as String);
bool sameDay(DateTime a, DateTime b) => a.year == b.year && a.month == b.month && a.day == b.day;
String clock(int m) => '${(m ~/ 60).toString().padLeft(2,'0')}:${(m % 60).toString().padLeft(2,'0')}';
String? requiredText(String? v) => v == null || v.trim().isEmpty ? 'این فیلد ضروری است' : null;
String asciiDigits(String s) { const persian='۰۱۲۳۴۵۶۷۸۹'; const arabic='٠١٢٣٤٥٦٧٨٩'; for(var i=0;i<10;i++){s=s.replaceAll(persian[i], '$i').replaceAll(arabic[i], '$i');} return s; }
String? validCredits(String? v) { final n = int.tryParse(asciiDigits(v ?? '')); return n == null || n < 1 || n > 6 ? 'تعداد واحد باید بین ۱ تا ۶ باشد' : null; }
bool validRange(int a,int b) => a >= 0 && b <= 1440 && a < b;
List<Record> conflicts(Record candidate, Iterable<Record> sessions) => sessions.where((s) => s['id'] != candidate['id'] && s['day'] == candidate['day'] && (s['start'] as int) < (candidate['end'] as int) && (candidate['start'] as int) < (s['end'] as int)).toList();
List<Record> records(dynamic v) => (v as List? ?? []).map((e) => Map<String,dynamic>.from(e as Map)).toList();
String status(Record a, DateTime now) {
 if (a['done'] == true) return 'انجام شده';
 if (dateOf(a).isBefore(now)) return 'گذشته از موعد';
 if (a['extended'] != null) return 'تمدید شده';
 if (records(a['tasks']).any((t)=>t['done']==true)) return 'در حال انجام';
 return 'شروع نشده';
}
class CampusStore extends ChangeNotifier {
 CampusStore({this.prefs, DateTime? now}) { final raw = prefs?.getString('campuslife.v1'); if (raw != null) { try { data = Map<String,dynamic>.from(jsonDecode(raw) as Map); return; } catch (_) {} } data = seed(now ?? DateTime.now()); }
 final SharedPreferences? prefs;
 late Record data;
 List<Record> get courses => records(data['courses']);
 List<Record> get sessions => records(data['sessions']);
 List<Record> get activities => records(data['activities']);
 Record get profile => Map<String,dynamic>.from(data['profile'] as Map);
 Record get term => Map<String,dynamic>.from(data['term'] as Map);
 bool get dark => data['dark']==true;
 int nextId() { final n = data['nextId'] as int; data['nextId']=n+1; return n; }
 Record? course(int? id) { for(final c in courses) { if(c['id']==id) return c; } return null; }
 String courseName(int? id) => course(id)?['title'] as String? ?? 'بدون درس';
 List<Record> forCourse(int id) => activities.where((a)=>a['course']==id).toList();
 List<Record> onDay(DateTime d) => activities.where((a)=>sameDay(dateOf(a),d)).toList()..sort((a,b)=>dateOf(a).compareTo(dateOf(b)));
 List<Record> sessionsOn(DateTime d) { final start=DateTime.parse(term['start'] as String); final end=DateTime.parse(term['end'] as String); if(DateTime(d.year,d.month,d.day).isBefore(start)||DateTime(d.year,d.month,d.day).isAfter(end)) return []; return sessions.where((s)=>s['day']==weekDay(d)).toList()..sort((a,b)=>(a['start'] as int).compareTo(b['start'] as int)); }
 List<Record> upcoming(DateTime now) => activities.where((a)=>a['done']!=true && !dateOf(a).isBefore(now) && dateOf(a).isBefore(now.add(const Duration(days:7)))).toList()..sort((a,b)=>dateOf(a).compareTo(dateOf(b)));
 Future<void> save() async { notifyListeners(); await prefs?.setString('campuslife.v1',jsonEncode(data)); }
 Future<void> put(String collection, Record r) async { final list=records(data[collection]); final item=Map<String,dynamic>.from(r); item['id'] ??= nextId(); final i=list.indexWhere((e)=>e['id']==item['id']); if(i<0){list.add(item);}else{list[i]=item;} data[collection]=list; await save(); }
 Future<void> remove(String collection,int id) async { data[collection]=records(data[collection]).where((r)=>r['id']!=id).toList(); if(collection=='courses'){for(final k in ['sessions','activities']){data[k]=records(data[k]).where((r)=>r['course']!=id).toList();}} await save(); }
 Future<void> settings(Record p,Record t,bool d) async {data['profile']=p;data['term']=t;data['dark']=d;await save();}
 String export() => const JsonEncoder.withIndent('  ').convert({'app':'CampusLife','version':'1.0.0','exportedAt':DateTime.now().toUtc().toIso8601String(),...data});
 static Record seed(DateTime now){ final today=DateTime(now.year,now.month,now.day); String at(int offset,int hour)=>DateTime(today.year,today.month,today.day+offset,hour).toIso8601String(); return {
 'nextId':20,'dark':false,'profile':{'name':'دانشجو','id':'','major':'مهندسی کامپیوتر','university':'دانشگاه صنعتی شریف'},
 'term':{'title':'ترم فعال','start':at(-30,0),'end':at(90,0)},
 'courses':[{'id':1,'title':'برنامه‌سازی موبایل','code':'CE401','instructor':'استاد درس','credits':3,'room':'۱۰۲','color':0},{'id':2,'title':'ساختمان داده‌ها','code':'CE204','instructor':'استاد درس','credits':3,'room':'۲۰۱','color':1},{'id':3,'title':'ریاضیات گسسته','code':'CE102','instructor':'استاد درس','credits':3,'room':'۱۰۵','color':2}],
 'sessions':[{'id':4,'course':1,'day':weekDay(today),'start':480,'end':600,'room':'۱۰۲'},{'id':5,'course':2,'day':(weekDay(today)+1)%7,'start':600,'end':720,'room':'۲۰۱'}],
 'activities':[{'id':6,'course':1,'kind':'assignment','title':'تمرین دوم CampusLife','date':at(2,18),'notes':'پیاده‌سازی رابط کاربری','tasks':[{'title':'طراحی مدل داده','done':true},{'title':'پیاده‌سازی صفحات','done':false}],'done':false},{'id':7,'course':2,'kind':'quiz','title':'کوییز درخت‌ها','date':at(4,10),'room':'۲۰۱','prep':25,'done':false},{'id':8,'course':1,'kind':'project','title':'فاز اول پروژه','project':'پروژه ترم','date':at(6,16),'tasks':[{'title':'معماری پایه','done':false}],'done':false},{'id':9,'kind':'event','title':'جلسه انجمن علمی','date':at(0,15),'category':'دانشگاهی','room':'سالن اجتماعات','done':false}]};}
}
