# Categories Manager — Week 7 Offline-First

ترقية مشروع الأسبوع السادس مع الحفاظ على المصادقة وDio وGetX وعمليات Categories CRUD.

## الميزات
- Dual Local Storage: Drift/SQLite أو Hive عبر `const bool useHiveStorage = false;` في `lib/main.dart`.
- `CategoryLocalSource` واجهة مشتركة للمحركين.
- عمليات الإضافة والتعديل والحذف تبدأ محلياً وتُعرض فوراً.
- حالات `synced`, `pendingCreate`, `pendingUpdate`, `pendingDelete`.
- مزامنة على مرحلتين: Push Pending ثم Pull & Merge.
- Rollback عند استجابة HTTP 4xx.
- مراقبة `connectivity_plus` مع فحص HTTP HEAD فعلي للخادم.
- بنر اتصال عام عبر `GetMaterialApp.builder` ومزامنة تلقائية عند عودة الاتصال.
- إحصائيات وشارات حالات ونافذة حذف محلي/نهائي.

## التثبيت والتوليد
يتطلب Flutter 3.22+ وDart 3.3+.

```bash
# لأن الأرشيف الأصلي لا يتضمن مجلدات المنصات Android/iOS
flutter create .
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter analyze
flutter run
```

ملف Drift المولد `app_database.g.dart` ينشأ بالأمر أعلاه من تعريف `app_database.dart`.

## التبديل بين التخزين
- Drift (الافتراضي): `const bool useHiveStorage = false;`
- Hive: غيّرها إلى `true` فقط.

## API
المسارات الافتراضية محفوظة كما في نسخة الأسبوع السادس في `main.dart` ويمكن تمريرها بـ `--dart-define`. راجع Swagger للتأكد من مسارات المصادقة وبنية رد POST؛ الخادم قد يختلف عن الافتراضات.

## سلوك الحذف
- إزالة من الهاتف فقط: يحذف النسخة المحلية دون إرسال DELETE.
- حذف نهائي: يسجل `pendingDelete` محلياً، ثم يرسل DELETE عند توفر الشبكة.

## ملاحظات فنية مهمة
- طلبات HTTP غير 4xx (مثل انقطاع الاتصال أو 5xx) تبقى معلّقة لإعادة المحاولة لاحقاً.
- استجابة 4xx تؤدي إلى Rollback للعملية الحالية.
- المزامنة تحفظ التعديلات المحلية المعلقة ولا تستبدلها ببيانات Pull.
- لم أتمكن من تشغيل Flutter SDK أو الوصول إلى API الحي داخل بيئة إعداد الأرشيف؛ نفّذ أوامر التوليد والتحليل على جهازك، وتحقق من مسارات API مع Swagger قبل التسليم.
