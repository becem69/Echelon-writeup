.class public Llib/core/tracker/Ossm;
.super Ljava/lang/Object;


# instance fields
.field private abpsk:Ljava/lang/String;

.field private dcijjw:I

.field private kn:Ljava/util/HashMap;

.field private quvbmg:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    iput-object v3, p0, Llib/core/tracker/Ossm;->kn:Ljava/util/HashMap;

    return-void
.end method


# virtual methods
.method public encodeData()Ljava/lang/String;
    .locals 1

    const-string v0, "config_runtime_session_handler_v3"

    return-object v0
.end method

.method public processId(Ljava/lang/Object;)Z
    .locals 1

    if-eqz p1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public updateKey()I
    .locals 2

    const/16 v0, 0x639e

    add-int/lit8 v0, v0, 0x5d

    return v0
.end method
