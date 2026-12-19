import 'package:intl/intl.dart';
import 'database.dart';
class ObligationEngine {
 Future<void> process({DateTime? clock}) async {
  final now=clock??DateTime.now(); final db=await PTMSDatabase.instance.db;
  final contracts=await db.query('contracts',where:"status='active'");
  for(final c in contracts){
   final start=DateTime.parse(c['start_date'] as String), end=DateTime.parse(c['end_date'] as String);
   var month=DateTime(start.year,start.month); final last=DateTime(now.year,now.month);
   while(!month.isAfter(last)&&!month.isAfter(DateTime(end.year,end.month))){
    final period=DateFormat('yyyy-MM').format(month);
    final day=(c['due_day'] as int? ?? 1).clamp(1,DateTime(month.year,month.month+1,0).day);
    final due=DateTime(month.year,month.month,day), first=DateTime(month.year,month.month), finalDay=DateTime(month.year,month.month+1,0);
    final a=start.isAfter(first)?start:first, z=end.isBefore(finalDay)?end:finalDay;
    if(!a.isAfter(z)){
     var amount=(c['rent'] as num).toDouble();
     if((c['prorate'] as int? ?? 1)==1&&(a!=first||z!=finalDay)) amount*=((z.difference(a).inDays+1)/finalDay.day);
     await db.insert('obligations',{'contract_id':c['id'],'tenant_id':c['tenant_id'],'unit_id':c['unit_id'],'kind':'rent','period':period,'due_date':DateFormat('yyyy-MM-dd').format(due),'amount':double.parse(amount.toStringAsFixed(2)),'paid':0,'status':'unpaid'},conflictAlgorithm:ConflictAlgorithm.ignore);
    }
    month=DateTime(month.year,month.month+1);
   }
  }
  await db.rawUpdate("UPDATE obligations SET status=CASE WHEN paid>=amount THEN 'paid' WHEN paid>0 THEN 'partial' WHEN due_date < ? THEN 'overdue' ELSE 'unpaid' END WHERE status!='cancelled'",[DateFormat('yyyy-MM-dd').format(now)]);
 }
}
