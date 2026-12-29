# Vibra — مشروع Flutter مخصص لـ Android

هذا المشروع مخصص لبناء تطبيق Android (APK/AAB) فقط.

## البناء
يتطلب Flutter stable وAndroid SDK. من مجلد المشروع نفّذ:

```bash
flutter create --platforms=android --org com.vibra.app .
flutter pub get
flutter analyze
flutter build apk --release
```

ملف APK الناتج:
`build/app/outputs/flutter-apk/app-release.apk`

## البناء من الهاتف عبر GitHub Actions
1. ارفع محتويات المجلد إلى مستودع GitHub.
2. افتح تبويب Actions.
3. شغّل `Build Android APK`.
4. نزّل artifact باسم `vibra-release-apk` بعد نجاح البناء.

## الموجود
- موجز فيديو عمودي ومشغل فيديو.
- فيديوهات تجريبية عبر الإنترنت.
- إعجاب محلي داخل الجلسة.
- اختيار فيديو من المعرض ومعاينته محلياً.
- صفحات البحث والملف الشخصي والرسائل كواجهات أولية.

## حدود النسخة
هذه نسخة MVP أولية وليست منصة اجتماعية مكتملة. تسجيل الدخول الفعلي، رفع الفيديوهات للجميع، حفظ الإعجابات والتعليقات والمتابعة، والرسائل الخاصة تحتاج Backend وقواعد أمان. الفيديو المختار من المعرض لا يُرفع إلى الإنترنت في هذه النسخة.

## فحص
يشغّل workflow الأمر `flutter analyze` قبل بناء APK. لا يمكن ضمان خلو البناء من أخطاء بيئة البناء قبل تشغيله فعلياً في Flutter/Android SDK.
