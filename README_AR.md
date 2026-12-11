# NEXORA
**منصة موحدة لإدارة الأعمال والإنتاجية**  
المطور: **MOUHAMED MA** · GitHub: @sofbflt-cloud

يوفر Nexora تطبيق Android واحدًا للوصول إلى أربعة أنظمة مستقلة: Immich للوسائط، AppFlowy لمساحة العمل، Plane للمشاريع، وTwenty لإدارة العملاء. التطبيق Flutter بواجهة تنقل موحدة وWebView لفتح واجهات الخدمات المنشورة على خوادم منفصلة.

## الحالة: نسخة تطوير وليست جاهزة للإطلاق العام
المستودع يحتوي عميل Android وأتمتة استيراد المصادر ومسودات الوثائق القانونية وCI. لا يحتوي APK على الخوادم الأربعة أو قواعد بياناتها. يجب استيراد الخدمات ونشرها وتأمينها بشكل مستقل. توافق خادم مزامنة AppFlowy ما زال يحتاج الحسم.

## بناء APK
المتطلبات: Flutter stable وDart 3.11 أو أحدث وAndroid SDK وJDK 17.

    cd apps/mobile
    python3 tool/generate_icon.py
    flutter pub get
    dart run flutter_launcher_icons
    flutter analyze
    flutter test
    flutter create --org com.nexora --project-name nexora --platforms=android .
    cd ../..
    bash scripts/configure_android_project.sh
    cd apps/mobile
    flutter build apk --release

الناتج: apps/mobile/build/app/outputs/flutter-apk/app-release.apk

GitHub Actions يبني APK معاينة غير موقّع بمفتاح إنتاج ويرفعه كـ Artifact. يجب إعداد مفتاح توقيع آمن قبل النشر العام.

## استيراد المستودعات
راجع UPSTREAMS.yml وdocs/UPSTREAM_IMPORT_AND_LICENSES.md ثم شغّل:

    bash scripts/import_upstreams.sh

تُستورد Immich وAppFlowy وPlane كأرشيفات مصدرية من Commit محدد دون تاريخ Git. يثبت Twenty كـ Git Submodule لحجمه الكبير ووجود ملفات Enterprise برخصة تجارية. لجلبه:

    git submodule update --init upstream/twenty

لا تنسخ أو توزع ملفات Twenty التي تحمل @license Enterprise دون الاشتراك التجاري المطلوب.

## ربط الخدمات
افتح إعدادات التطبيق وأدخل عناوين HTTPS لخوادم Immich وAppFlowy المتوافق وPlane وTwenty. كل خدمة مسؤولة عن تسجيل الدخول والصلاحيات، وتعمل على خادم منفصل عن APK.

## الخصوصية والشروط
الوثائق داخل legal/ مسودات وليست نهائية. يجب استكمال الاسم القانوني للمشغّل والعنوان وبريد الدعم والخصوصية ومدد الاحتفاظ ومواقع الاستضافة ومزودي المعالجة والاختصاص القانوني، ثم مراجعتها قانونيًا.

كود Nexora الأصلي مقصود أن يكون AGPL-3.0-only، وتبقى المصادر الأصلية تحت تراخيصها وإشعاراتها.
