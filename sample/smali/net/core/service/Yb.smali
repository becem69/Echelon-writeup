.class public Lnet/core/service/Yb;
.super Ljava/lang/Object;


# instance fields
.field private ahf31:I

.field private s1:Ljava/util/HashMap;

.field private s6vok:Z

.field private tuspv:Z


# direct methods
.method public constructor <init>()V
    .locals 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lnet/core/service/Yb;->s1:Ljava/util/HashMap;

    return-void
.end method


# virtual methods
.method public getToken()Ljava/lang/String;
    .locals 1

    const-string v0, "sdk_data_sync_cache_worker_timeout"

    return-object v0
.end method

.method public processStatus()Ljava/lang/String;
    .locals 1

    const-string v0, "sdk_data_sync_cache_worker_timeout"

    return-object v0
.end method

.method public resetKey()Z
    .locals 3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/32 v2, 0x2a599b

    cmp-long v0, v0, v2

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public setMode()I
    .locals 2

    const/16 v0, 0x1a67

    add-int/lit8 v0, v0, 0x5e

    return v0
.end method
