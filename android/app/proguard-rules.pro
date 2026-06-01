# === UCrop ===
-keep class com.yalantis.ucrop.** { *; }
-dontwarn com.yalantis.ucrop.**

# === OkHttp & Okio ===
-keep class okhttp3.** { *; }
-dontwarn okhttp3.**
-keep class okio.** { *; }
-dontwarn okio.**

# === Flutter-related ===
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugins.** { *; }
-keep class io.flutter.embedding.** { *; }

# Optional: Prevent R8 from stripping your model classes
-keep class com.example.cureapp.models.** { *; }

# === Google Play Core (to prevent R8 removing SplitInstall classes) ===
-keep class com.google.android.play.core.** { *; }
-dontwarn com.google.android.play.core.**
-keep class com.google.android.play.core.tasks.** { *; }
-dontwarn com.google.android.play.core.tasks.**

# === Flutter internal classes ===
-keep class io.flutter.embedding.** { *; }
-dontwarn io.flutter.embedding.**

# === Optional fixes for plugins ===
-keep class com.yalantis.ucrop.** { *; }
-keep class okhttp3.** { *; }
-keep class okio.** { *; }
-dontwarn okhttp3.**
-dontwarn okio.**
