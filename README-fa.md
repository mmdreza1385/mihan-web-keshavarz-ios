# میهن وب کشاورز برای iOS

این مخزن نسخهٔ iOS برنامه را از محتوای APK آماده می‌کند. فایل پروژه داخل `MihanWeb-iOS(3).zip` است و شامل پوستهٔ SwiftUI، محتوای وب اصلی برنامه در WKWebView و میان‌بُر App Intents برای بازکردن برنامه می‌شود. کلید ارسال پیامک که داخل APK بود از نسخهٔ iOS حذف شده است.

## ساخت IPA بدون Mac

با هر push به شاخهٔ `main`، GitHub Actions پروژه را روی runner مک می‌سازد و فایل `MihanWeb-unsigned.ipa` را به‌عنوان artifact با نام `MihanWeb-ipa` ذخیره می‌کند. اجرای موفق اخیر در تب Actions مخزن در دسترس است. artifactها بعد از ۱۴ روز منقضی می‌شوند.

این IPA امضا نشده است و iOS آن را مستقیم نصب نمی‌کند. نصب روی آیفون نیاز به امضای معتبر Apple دارد. برای امضای شخصی، از رایانهٔ Windows و Apple ID خودتان در ابزار sideload استفاده کنید؛ Apple ID یا گواهی خصوصی‌تان را در این گفتگو نفرستید.

## پروژه

- Xcode project: `MihanKeshavarzIOS.xcodeproj`
- Bundle ID: `ir.mihanwebkeshavarz`
- حداقل iOS: 16
- SwiftUI + WebKit + App Intents
- صفحه‌ها و منطق اصلی از HTML همراه APK نگه داشته شده‌اند؛ این نسخه بازنویسی بومی تک‌تک صفحه‌ها نیست.
