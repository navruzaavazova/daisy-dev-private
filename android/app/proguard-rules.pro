# Игнорируем PushProvisioning (Google/Apple Wallet)
-dontwarn com.stripe.android.pushProvisioning.**

-keep class com.stripe.android.** { *; }
-dontwarn com.stripe.android.**

# device_calendar отдаёт календари в Dart через Gson: R8 обфусцирует поля
# моделей, в Dart они приходят null (isReadOnly → true) и в release-сборке
# «No writable calendars found». См. README плагина, issue #99.
-keep class com.builttoroam.devicecalendar.** { *; }
