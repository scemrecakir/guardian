# Guardian Remote iOS Builder

Windows üzerinde çalışan Guardian APK Studio için GitHub-hosted macOS/Xcode derleme hattı.

## Workflow

GitHub > Actions > **Guardian iOS IPA Build** > Run workflow.

- Runner: macOS 15
- Xcode: GitHub-hosted Xcode
- iOS deployment target: 12.0 (projenin ve bağımlılıklarının desteklemesi gerekir)
- Output artifact: `guardian-ios-build`
- Build output is available under Actions > selected run > Artifacts.

## Önemli: kaynak kod

Bu depo başlangıçta yalnızca README içeriyordu. Gerçek iOS uygulamasının `.xcodeproj` veya `.xcworkspace` dosyası ve kaynak kodu henüz depoda bulunmuyor. Derleme başlatılmadan önce Guardian uygulamasının iOS kaynak projesi bu depoya eklenmelidir. Workflow kaynak yoksa açık hata verir.

## IPA imzalama

İmzalı, cihaza kurulabilir IPA üretmek için Apple Developer hesabından alınan uygun sertifika ve provisioning profile gerekir. GitHub repository Settings > Secrets and variables > Actions bölümünde şu secrets tanımlanmalıdır:

- `IOS_CERTIFICATE_BASE64`: .p12 sertifikasının Base64 içeriği
- `IOS_CERTIFICATE_PASSWORD`: .p12 parolası
- `IOS_PROVISIONING_PROFILE_BASE64`: .mobileprovision dosyasının Base64 içeriği
- `IOS_KEYCHAIN_PASSWORD`: geçici macOS keychain parolası
- `IOS_TEAM_ID`: Apple Developer Team ID

Ayrıca dağıtım yöntemine uygun `ExportOptions.plist` dosyası depo köküne eklenmelidir.

**Güvenlik:** Sertifika, provisioning profile veya parolaları kaynak koda, ZIP dosyasına ya da sohbete koymayın. Yalnızca GitHub Actions Secrets kullanın.

## iPhone 5s / iOS 12.5.7

iPhone 5s ARM64 cihazdır. Projenin minimum deployment target değeri iOS 12.0 veya daha düşük olmalı; kullanılan SDK, framework ve üçüncü taraf kütüphaneler iOS 12 ve ARM64 ile uyumlu olmalıdır. Sadece deployment target değerini 12.0'a zorlamak uyumluluğu garanti etmez.

## Yerel geliştirme

Windows/Android worker IPA derleyemez. Xcode derlemesi GitHub-hosted macOS runner üzerinde yapılır.
