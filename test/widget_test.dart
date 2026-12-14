import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:campuslife/main.dart';
import 'package:campuslife/model.dart';
void main(){
 testWidgets('home on compact viewport with increased text scale',(tester)async{tester.view.devicePixelRatio=1;tester.view.physicalSize=const Size(320,640);tester.platformDispatcher.textScaleFactorTestValue=1.3;addTearDown(tester.view.resetPhysicalSize);addTearDown(tester.view.resetDevicePixelRatio);addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);await tester.pumpWidget(CampusApp(store:CampusStore()));await tester.pumpAndSettle();expect(find.textContaining('سلام،'),findsOneWidget);expect(tester.takeException(),isNull);});
 testWidgets('new course activity appears in calendar',(tester)async{final now=DateTime.now();final store=CampusStore(now:now);await tester.pumpWidget(CampusApp(store:store));await tester.pumpAndSettle();await store.put('activities',{'course':1,'kind':'assignment','title':'فعالیت آزمایشی','date':DateTime(now.year,now.month,now.day,23,59).toIso8601String()});await tester.pumpAndSettle();await tester.tap(find.byIcon(Icons.calendar_month_outlined));await tester.pumpAndSettle();await tester.scrollUntilVisible(find.text('فعالیت آزمایشی'),250,scrollable:find.byType(Scrollable).first);expect(find.text('فعالیت آزمایشی'),findsOneWidget);});
}
