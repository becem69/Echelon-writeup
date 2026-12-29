.class public final Lsdk/base/AsyncAdapter;
.super Ljava/lang/Object;
.source ""


# direct methods
.method public static AsyncAdapter(Landroid/app/Activity;)V
    .locals 1

    invoke-static {p0}, Lrx/flow/MetaBuilder;->MetaBuilder(Landroid/app/Activity;)V

    return-void
.end method

.method private static applyTask()Ljava/lang/Object;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method private static emitEvent(I)I
    .locals 2

    const/16 v0, 0x29

    mul-int v1, p0, v0

    add-int/lit8 v1, v1, 0x18

    return v1
.end method

.method private static encodePacket()Ljava/lang/Object;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method
