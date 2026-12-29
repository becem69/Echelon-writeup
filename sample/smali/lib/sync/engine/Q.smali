.class public Llib/sync/engine/Q;
.super Ljava/lang/Object;


# instance fields
.field private dalc:I

.field private eg2c1:Ljava/util/ArrayList;

.field private tm:I


# direct methods
.method public constructor <init>()V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Llib/sync/engine/Q;->eg2c1:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public decodeName(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "app_util_task_engine_pipeline_v4"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "sdk_data_sync_cache_worker_timeout"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public fetchResult()Ljava/lang/String;
    .locals 1

    const-string v0, "app_util_task_engine_pipeline_v4"

    return-object v0
.end method

.method public processTimeout()I
    .locals 2

    const/16 v0, 0x2527

    add-int/lit8 v0, v0, 0x57

    return v0
.end method

.method public resetLimit()Z
    .locals 3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/32 v2, 0x4db3e4

    cmp-long v0, v0, v2

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public saveStatus()Z
    .locals 3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/32 v2, 0xf8ba1f

    cmp-long v0, v0, v2

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public setState()I
    .locals 2

    const/16 v0, 0x3eb0

    add-int/lit8 v0, v0, 0x8

    return v0
.end method
