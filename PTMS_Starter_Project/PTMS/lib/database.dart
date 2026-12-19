import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';
class PTMSDatabase {
 PTMSDatabase._(); static final instance=PTMSDatabase._(); Database? _database;
 Future<Database> get db async=>_database??=await _open();
 Future<Database> _open() async {
  final path=await getDatabasesPath();
  return openDatabase(p.join(path,'ptms.db'),version:1,onConfigure:(d)async=>d.execute('PRAGMA foreign_keys=ON'),onCreate:(d,v)async{
   final b=d.batch();
   b.execute('CREATE TABLE properties(id INTEGER PRIMARY KEY,name TEXT NOT NULL,description TEXT,address TEXT,floors INTEGER,notes TEXT,status TEXT DEFAULT \'active\',created_at TEXT NOT NULL)');
   b.execute('CREATE TABLE units(id INTEGER PRIMARY KEY,property_id INTEGER NOT NULL REFERENCES properties(id),name TEXT NOT NULL,floor INTEGER,type TEXT,area REAL,rent REAL NOT NULL DEFAULT 0,status TEXT DEFAULT \'available\',notes TEXT)');
   b.execute('CREATE TABLE tenants(id INTEGER PRIMARY KEY,name TEXT NOT NULL,phone TEXT,identity_no TEXT,address TEXT,notes TEXT)');
   b.execute('CREATE TABLE contracts(id INTEGER PRIMARY KEY,tenant_id INTEGER NOT NULL REFERENCES tenants(id),unit_id INTEGER NOT NULL REFERENCES units(id),owner_name TEXT,owner_identity TEXT,owner_phone TEXT,owner_address TEXT,rent REAL NOT NULL,deposit REAL DEFAULT 0,currency TEXT DEFAULT \'YER\',period TEXT DEFAULT \'monthly\',due_day INTEGER DEFAULT 1,start_date TEXT NOT NULL,end_date TEXT NOT NULL,prorate INTEGER DEFAULT 1,terms TEXT,status TEXT DEFAULT \'draft\',created_at TEXT NOT NULL)');
   b.execute('CREATE TABLE services(id INTEGER PRIMARY KEY,name TEXT NOT NULL,property_id INTEGER,unit_id INTEGER,cost_type TEXT NOT NULL,amount REAL NOT NULL,allocation TEXT DEFAULT \'equal\',active INTEGER DEFAULT 1,notes TEXT)');
   b.execute('CREATE TABLE obligations(id INTEGER PRIMARY KEY,contract_id INTEGER NOT NULL REFERENCES contracts(id),tenant_id INTEGER NOT NULL REFERENCES tenants(id),unit_id INTEGER NOT NULL REFERENCES units(id),kind TEXT NOT NULL,period TEXT NOT NULL,due_date TEXT NOT NULL,amount REAL NOT NULL,paid REAL DEFAULT 0,status TEXT DEFAULT \'unpaid\',UNIQUE(contract_id,period,kind))');
   b.execute('CREATE TABLE payments(id INTEGER PRIMARY KEY,obligation_id INTEGER NOT NULL REFERENCES obligations(id),paid_at TEXT NOT NULL,amount REAL NOT NULL,method TEXT,reference TEXT,notes TEXT,receipt_path TEXT)');
   b.execute('CREATE TABLE attachments(id INTEGER PRIMARY KEY,entity_type TEXT NOT NULL,entity_id INTEGER NOT NULL,path TEXT NOT NULL,file_name TEXT,mime_type TEXT,created_at TEXT NOT NULL)');
   await b.commit(noResult:true);
  });
 }
}
