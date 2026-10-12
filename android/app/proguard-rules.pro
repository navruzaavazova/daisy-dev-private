# Игнорируем PushProvisioning (Google/Apple Wallet)
-dontwarn com.stripe.android.pushProvisioning.**

-keep class com.stripe.android.** { *; }
-dontwarn com.stripe.android.**

# device_calendar отдаёт календари в Dart через Gson: R8 обфусцирует поля
# моделей, в Dart они приходят null (isReadOnly → true) и в release-сборке
# «No writable calendars found». См. README плагина, issue #99.
-keep class com.builttoroam.devicecalendar.** { *; }

# native_geofence (+ WorkManager it pulls in). WorkManager's InitializationProvider is merged
# into EVERY build (incl. prod) once the plugin is a dependency; R8 stripping WorkDatabase_Impl
# crashes the app on startup.
-keep class com.chunkytofustudios.native_geofence.** { *; }
-keep class * extends androidx.room.RoomDatabase { <init>(); }
-keep class androidx.work.impl.WorkDatabase_Impl { *; }
-keep class androidx.work.** { *; }
# flutter_local_notifications serializes details with Gson.
-keep class com.dexterous.** { *; }
-keepattributes Signature
-keepattributes *Annotation*
