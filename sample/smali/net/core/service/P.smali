.class public Lnet/core/service/P;
.super Ljava/lang/Object;


# instance fields
.field private aid:J

.field private cce6:J

.field private pbfpy:J

.field private z2yid:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>()V
    .locals 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, p0, Lnet/core/service/P;->z2yid:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public buildToken()Ljava/lang/String;
    .locals 1

    const-string v0, "app_util_task_engine_pipeline_v4"

    return-object v0
.end method

.method public isCount(Ljava/lang/Object;)Z
    .locals 1

    if-eqz p1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public onData()I
    .locals 2

    const/16 v0, 0x70fa

    add-int/lit8 v0, v0, 0x12

    return v0
.end method

.method public parseVersion()Z
    .locals 3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/32 v2, 0xc5c5f3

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

    const/16 v0, 0x35b1

    add-int/lit8 v0, v0, 0x1b

    return v0
.end method
