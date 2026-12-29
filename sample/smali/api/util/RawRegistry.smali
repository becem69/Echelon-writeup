.class public final Lapi/util/RawRegistry;
.super Ljava/lang/Object;
.source ""


# direct methods
.method public static RawRegistry(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 1

    invoke-static {p0, p1}, Lnet/base/EventProvider;->EventProvider(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method private static pollSlot(I)I
    .locals 2

    const/16 v0, 0x3a

    mul-int v1, p0, v0

    add-int/lit8 v1, v1, 0xe

    return v1
.end method

.method private static wrapJob()Ljava/lang/Object;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method
