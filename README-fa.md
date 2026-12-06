# میهن وب کشاورز برای iOS

این مخزن نسخهٔ iOS برنامه را از محتوای APK آماده می‌کند. فایل پروژه داخل `MihanWeb-iOS(3).zip` است و شامل پوستهٔ SwiftUI، محتوای وب اصلی برنامه در WKWebView و میان‌بُر App Intents برای بازکردن برنامه می‌شود. کلید ارسال پیامک که داخل APK بود از نسخهٔ iOS حذف شده است.

## ساخت IPA بدون Mac

با هر push به شاخهٔ `main`، GitHub Actions پروژه را روی runner مک می‌سازد و فایل `MihanWeb-unsigned.ipa` را به‌عنوان artifact با نام `MihanWeb-ipa` ذخیره می‌کند. اجرای فعلی در تب Actions مخزن در دسترس است. artifactها بعد از ۱۴ روز منقضی می‌شوند.

برای نصب روی آیفون، IPA امضانشده را روی رایانهٔ Windows بگیرید و با ابزار sideload مورداعتمادتان و Apple ID خودتان امضا و نصب کنید. فایل artifact خام به‌تنهایی مستقیماً روی آیفون نصب نمی‌شود.

## پروژه

- Xcode project: `MihanKeshavarzIOS.xcodeproj`
- Bundle ID: `com.mihanweb.keshavarz`
- حداقل iOS: 16
- SwiftUI + WebKit + App Intents
- صفحه‌ها و منطق اصلی از HTML همراه APK نگه داشته شده‌اند؛ این نسخه بازنویسی بومی تک‌تک صفحه‌ها نیست.

