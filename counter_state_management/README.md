# Interactive Counter — GetX & Riverpod 2.x

تطبيق Flutter يعيد تنفيذ فكرة العداد التفاعلي مرتين، بواجهتين متطابقتين:

1. **GetX:** `GetxController` مع تحديث الواجهة باستخدام `Obx`.
2. **Riverpod 2.x:** `StateNotifier` و`StateNotifierProvider.autoDispose` مع `ConsumerWidget`.

## الوظائف
- زيادة العداد وإنقاصه وإعادة ضبطه.
- مؤقت قابل للتشغيل والإيقاف المؤقت، مع عرض الزمن المنقضي.
- مراقبة دورة حياة التطبيق باستخدام `WidgetsBindingObserver`.
- إيقاف المؤقت تلقائيًا عند انتقال التطبيق إلى الخلفية أو حالة غير نشطة.
- سجل موجز للأحداث، وتنظيف المؤقت ومراقب دورة الحياة عند التخلص من الشاشة/المتحكم.

## التشغيل
```bash
flutter pub get
flutter run
```

## الملفات
- `lib/main.dart` — التطبيق والتنفيذان.
- `pubspec.yaml` — الاعتماديات.

## نشره على GitHub
لم يتم إنشاء رابط GitHub لأن هذه الجلسة لا تملك وصولًا موصولًا إلى حساب GitHub. بعد فك ضغط المجلد، أنشئ مستودعًا فارغًا في حسابك ثم نفّذ:

```bash
git init
git add .
git commit -m "Add GetX and Riverpod counter implementations"
git branch -M main
git remote add origin https://github.com/USERNAME/REPOSITORY.git
git push -u origin main
```
