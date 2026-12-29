.class public Llib/sync/engine/C;
.super Ljava/lang/Object;


# instance fields
.field private cn:J

.field private qcrt:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Llib/sync/engine/C;->qcrt:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public formatStatus()Z
    .locals 3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/32 v2, 0x71ed86

    cmp-long v0, v0, v2

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public hasConfig()Ljava/lang/String;
    .locals 1

    const-string v0, "default_execution_model_provider_api_v2"

    return-object v0
.end method

.method public processTimeout()I
    .locals 2

    const/16 v0, 0x71fc

    add-int/lit8 v0, v0, 0x60

    return v0
.end method

.method public saveVersion()Z
    .locals 3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/32 v2, 0xec6175

    cmp-long v0, v0, v2

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
