# 3. Keep ReLinker 
-keep class com.getkeepsafe.relinker.** { *; }
-keep interface com.getkeepsafe.relinker.** { *; }

# Google Play Billing Library Rules
-keep class com.android.billingclient.api.** { *; }
-dontwarn com.android.billingclient.api.**

# Explicitly preserve ProxyBillingActivity and key IPC interfaces
-keep class com.android.billingclient.api.ProxyBillingActivity { *; }
-keep class com.android.billingclient.api.PurchasesUpdatedListener { *; }
-keep class com.android.billingclient.api.AcknowledgePurchaseParams { *; }
-keep class com.android.billingclient.api.ConsumeParams { *; }
-keep class com.android.billingclient.api.ProductDetails { *; }
-keep class com.android.billingclient.api.Purchase { *; }

# Prevent obfuscation of PendingIntent extras and parcelables passed between activities
-keepclassmembers class * implements android.os.Parcelable {
    public static final android.os.Parcelable$Creator *;
}
