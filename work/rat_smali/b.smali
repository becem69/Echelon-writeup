.class public abstract synthetic Lb;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static bridge synthetic a(Landroid/accessibilityservice/AccessibilityService$ScreenshotResult;)Landroid/graphics/ColorSpace;
    .registers 1

    .line 1
    invoke-virtual {p0}, Landroid/accessibilityservice/AccessibilityService$ScreenshotResult;->getColorSpace()Landroid/graphics/ColorSpace;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic b(Landroid/accessibilityservice/AccessibilityService$ScreenshotResult;)Landroid/hardware/HardwareBuffer;
    .registers 1

    .line 1
    invoke-virtual {p0}, Landroid/accessibilityservice/AccessibilityService$ScreenshotResult;->getHardwareBuffer()Landroid/hardware/HardwareBuffer;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic c(Landroid/accessibilityservice/AccessibilityService;Lu0;Ll;)V
    .registers 4

    .line 1
    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1, p2}, Landroid/accessibilityservice/AccessibilityService;->takeScreenshot(ILjava/util/concurrent/Executor;Landroid/accessibilityservice/AccessibilityService$TakeScreenshotCallback;)V

    return-void
.end method

.method public static bridge synthetic d(Lvdc/xf/ml/H;Landroid/graphics/Region;)V
    .registers 3

    .line 1
    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Landroid/accessibilityservice/AccessibilityService;->setTouchExplorationPassthroughRegion(ILandroid/graphics/Region;)V

    return-void
.end method

.method public static bridge synthetic e(Lvdc/xf/ml/H;Ljava/util/concurrent/Executor;Ll;)V
    .registers 4

    .line 1
    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1, p2}, Landroid/accessibilityservice/AccessibilityService;->takeScreenshot(ILjava/util/concurrent/Executor;Landroid/accessibilityservice/AccessibilityService$TakeScreenshotCallback;)V

    return-void
.end method

.method public static bridge synthetic f()Z
    .registers 1

    .line 1
    invoke-static {}, Landroid/os/Environment;->isExternalStorageManager()Z

    move-result v0

    return v0
.end method

.method public static bridge synthetic g(Lvdc/xf/ml/H;Landroid/graphics/Region;)V
    .registers 3

    .line 1
    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Landroid/accessibilityservice/AccessibilityService;->setGestureDetectionPassthroughRegion(ILandroid/graphics/Region;)V

    return-void
.end method
