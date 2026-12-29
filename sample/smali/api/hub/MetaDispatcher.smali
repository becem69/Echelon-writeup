.class public final Lapi/hub/MetaDispatcher;
.super Ljava/lang/Object;
.source ""


# direct methods
.method public static MetaDispatcher(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 1

    invoke-static {p0, p1}, Lio/pool/ProxyProcessor;->ProxyProcessor(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method private static pollItem()Ljava/lang/Object;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method private static syncEvent(I)I
    .locals 2

    const/16 v0, 0x44

    mul-int v1, p0, v0

    add-int/lit8 v1, v1, 0x1a

    return v1
.end method
