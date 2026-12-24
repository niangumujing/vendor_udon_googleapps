#
# Prebuilt Google suite & Gboard replacements for udon (Android 17 / arm64,
# presigned by Google; keeps stock DocumentsUI, Camera, and Wallpapers).
#

PRODUCT_SOONG_NAMESPACES += \
    vendor/udon/googleapps

# Input method: Gboard (Pixel preload arm64-v8a APK, presigned by Google).
#   versionName: 15.1.08.726012951-preload-arm64-v8a (minSdk 26, extractNativeLibs=false)
#   sha256: 3d72d32f199d61e2087dd2ff36eaedf5cd778fadd5122eadaf32d1613f2a7fd6
PRODUCT_PACKAGES += \
    LatinIMEGooglePrebuilt

# Google suite replacements for stock AOSP/LineageOS apps.
PRODUCT_PACKAGES += \
    PrebuiltBugle \
    GoogleDialer \
    GoogleContacts \
    PrebuiltDeskClockGoogle \
    CalendarGooglePrebuilt \
    CalculatorGooglePrebuilt \
    Photos \
    Chrome-Stub \
    TrichromeLibrary-Stub \
    WebViewGoogle-Stub

PRODUCT_COPY_FILES += \
    vendor/udon/googleapps/GoogleApps/Chrome/Chrome.apk.gz:$(TARGET_COPY_OUT_PRODUCT)/app/Chrome/Chrome.apk.gz \
    vendor/udon/googleapps/GoogleApps/TrichromeLibrary/TrichromeLibrary.apk.gz:$(TARGET_COPY_OUT_PRODUCT)/app/TrichromeLibrary/TrichromeLibrary.apk.gz \
    vendor/udon/googleapps/GoogleApps/WebViewGoogle/WebViewGoogle.apk.gz:$(TARGET_COPY_OUT_PRODUCT)/app/WebViewGoogle/WebViewGoogle.apk.gz
