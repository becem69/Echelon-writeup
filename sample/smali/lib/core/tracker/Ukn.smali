.class public Llib/core/tracker/Ukn;
.super Ljava/lang/Object;


# instance fields
.field private a3to2b:J

.field private hmdw:Ljava/util/ArrayList;

.field private kqya:Ljava/util/HashMap;

.field private r0:Ljava/util/HashMap;


# direct methods
.method public constructor <init>()V
    .locals 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Llib/core/tracker/Ukn;->hmdw:Ljava/util/ArrayList;

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Llib/core/tracker/Ukn;->kqya:Ljava/util/HashMap;

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    iput-object v3, p0, Llib/core/tracker/Ukn;->r0:Ljava/util/HashMap;

    return-void
.end method


# virtual methods
.method public buildMode()I
    .locals 2

    const/16 v0, 0x1deb

    add-int/lit8 v0, v0, 0x5

    return v0
.end method

.method public createTimeout()Z
    .locals 3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/32 v2, 0xcf7757

    cmp-long v0, v0, v2

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getType()Ljava/lang/String;
    .locals 1

    const-string v0, "config_runtime_session_handler_v3"

    return-object v0
.end method

.method public resetResult()I
    .locals 2

    const/16 v0, 0x67fc

    add-int/lit8 v0, v0, 0x60

    return v0
.end method

.method public setIndex()Z
    .locals 3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/32 v2, 0xf87bde

    cmp-long v0, v0, v2

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
