import 'database.dart';
class FinanceService {
 Future<int> recordPayment(int obligationId,double amount,{String method='cash',String? reference,String? notes}) async {
  if(amount<=0) throw ArgumentError('المبلغ يجب أن يكون أكبر من صفر');
  final db=await PTMSDatabase.instance.db;
  return db.transaction((t)async{
   final found=await t.query('obligations',where:'id=?',[obligationId]);
   if(found.isEmpty) throw StateError('الالتزام غير موجود');
   final o=found.first, due=(o['amount'] as num).toDouble()-(o['paid'] as num).toDouble();
   if(amount>due) throw ArgumentError('المبلغ أكبر من الرصيد المتبقي');
   final id=await t.insert('payments',{'obligation_id':obligationId,'paid_at':DateTime.now().toIso8601String(),'amount':amount,'method':method,'reference':reference,'notes':notes});
   final paid=(o['paid'] as num).toDouble()+amount;
   await t.update('obligations',{'paid':paid,'status':paid>=(o['amount'] as num).toDouble()?'paid':'partial'},where:'id=?',[obligationId]);
   return id;
  });
 }
}
