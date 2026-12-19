import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
class ContractPdfService {
 Future<void> preview(Map<String,Object?> c) async {
  final doc=pw.Document();
  doc.addPage(pw.MultiPage(build:(ctx)=>[
   pw.Center(child:pw.Text('RENTAL CONTRACT',style:pw.TextStyle(fontSize:22))),
   pw.SizedBox(height:20),pw.Text('Owner: ${c['owner_name']??''}'),
   pw.Text('Tenant: ${c['tenant_name']??''}'),pw.Text('Property: ${c['property_name']??''}'),
   pw.Text('Unit: ${c['unit_name']??''}'),pw.Text('Rent: ${c['rent']??''} ${c['currency']??'YER'}'),
   pw.Text('Period: ${c['start_date']??''} - ${c['end_date']??''}'),
   pw.Text('Terms: ${c['terms']??''}'),pw.SizedBox(height:70),
   pw.Text('Owner signature: __________________    Tenant signature: __________________'),
   pw.SizedBox(height:45),pw.Text('Owner fingerprint: __________  Tenant fingerprint: __________'),
   pw.SizedBox(height:45),pw.Text('Witness 1: __________________  Witness 2: __________________')
  ]));
  await Printing.layoutPdf(onLayout:(_)=>doc.save());
 }
}
