# Keep Flutter and Dart classes
-keep class io.flutter.** { *; }
-keep class androidx.** { *; }
-dontwarn io.flutter.**

# Keep GetX classes
-keep class com.get.** { *; }
-dontwarn com.get.**

# Keep your app's classes
-keep class com.example.lms.** { *; }

# Keep markdown parser classes  
-keep class io.github.johannesmp.** { *; }
-dontwarn io.github.johannesmp.**

# Remove logging
-assumenosideeffects class android.util.Log {
    public static *** d(...);
    public static *** v(...);
    public static *** i(...);
}
