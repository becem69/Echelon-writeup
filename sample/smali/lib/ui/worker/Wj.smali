.class public Llib/ui/worker/Wj;
.super Ljava/lang/Object;


# instance fields
.field private fz7v:Ljava/util/ArrayList;

.field private hq:I

.field private mhwp2b:Ljava/util/HashMap;

.field private wi:Z


# direct methods
.method public constructor <init>()V
    .locals 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Llib/ui/worker/Wj;->mhwp2b:Ljava/util/HashMap;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Llib/ui/worker/Wj;->fz7v:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public createState()I
    .locals 2

    const/16 v0, 0x4972

    add-int/lit8 v0, v0, 0x1f

    return v0
.end method

.method public decodeConfig()I
    .locals 2

    const/16 v0, 0xc8e

    add-int/lit8 v0, v0, 0x3c

    return v0
.end method

.method public decodeKey()I
    .locals 2

    const/16 v0, 0x7fb4

    add-int/lit8 v0, v0, 0x47

    return v0
.end method

.method public isResult()I
    .locals 2

    const/16 v0, 0xd8d

    add-int/lit8 v0, v0, 0x33

    return v0
.end method

.method public onName(Ljava/lang/Object;)Z
    .locals 1

    if-eqz p1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public setState()Z
    .locals 3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/32 v2, 0xddbdd1

    cmp-long v0, v0, v2

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
