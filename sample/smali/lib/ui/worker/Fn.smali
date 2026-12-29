.class public Llib/ui/worker/Fn;
.super Ljava/lang/Object;


# instance fields
.field private j27d:Ljava/lang/String;

.field private jmuh:Ljava/util/ArrayList;

.field private ogembc:I

.field private qml:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Llib/ui/worker/Fn;->jmuh:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public createName()I
    .locals 2

    const/16 v0, 0x3a4d

    add-int/lit8 v0, v0, 0x4

    return v0
.end method

.method public decodeIndex()Ljava/lang/String;
    .locals 1

    const-string v0, "config_runtime_session_handler_v3"

    return-object v0
.end method

.method public encodeIndex()Z
    .locals 3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/32 v2, 0x7dd260

    cmp-long v0, v0, v2

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
