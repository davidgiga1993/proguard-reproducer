# General
# Reorganize package structure
-flattenpackagehierarchy blob
-renamesourcefileattribute SourceFile
# Required for generics reflection (lists, maps, ..) as used by for example devson
-keepattributes SourceFile,LineNumberTable,Signature,InnerClasses

# For native methods, see http://proguard.sourceforge.net/manual/examples.html#native
-keepclasseswithmembernames class * {
    native <methods>;
}

# For enumeration classes, see http://proguard.sourceforge.net/manual/examples.html#enumerations
-keepclassmembers enum * {
    public static **[] values();
    public static ** valueOf(java.lang.String);
}

-dontwarn java.nio.**

# LIBGDX
#####################
-dontwarn com.badlogic.gdx.backends.android.AndroidFragmentApplication
-dontwarn com.badlogic.gdx.utils.GdxBuild
-dontwarn com.badlogic.gdx.physics.box2d.utils.Box2DBuild
-dontwarn com.badlogic.gdx.jnigen.BuildTarget*
-dontwarn com.badlogic.gdx.backends.lwjgl3.*
-dontwarn com.badlogic.gdx.graphics.g2d.freetype.*
-dontwarn org.lwjgl.**

# Remove mp3/ogg library
-assumenosideeffects class javazoom.jl.decoder.**
-assumenosideeffects class com.jcraft.**

#-keep,allowoptimization,allowobfuscation class org.objectweb.**
#-keep,allowoptimization,allowobfuscation class org.lwjgl.**
# -keep,allowoptimization,allowobfuscation class com.badlogic.**

# Required since it uses reflection
-keep class org.lwjgl.system.Callback* { *; }
-keep class org.slf4j.** {*;}

# -keepclassmembers,allowoptimization class org.lwjgl.** { *; }
# -keepclassmembers,allowoptimization class com.badlogic.** { *; }


# Remove runtime null checks for kotlin
-assumenosideeffects class kotlin.jvm.internal.Intrinsics {
    static void checkParameterIsNotNull(java.lang.Object, java.lang.String);
}

-keep public class org.devcore.Main {
    public static void main(java.lang.String[]);
}