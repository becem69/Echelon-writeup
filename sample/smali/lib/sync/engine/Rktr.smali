.class public Llib/sync/engine/Rktr;
.super Ljava/lang/Object;


# instance fields
.field private cl:I

.field private jua9cs:J

.field private xzhgjq:Ljava/util/HashMap;


# direct methods
.method public constructor <init>()V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Llib/sync/engine/Rktr;->xzhgjq:Ljava/util/HashMap;

    return-void
.end method


# virtual methods
.method public createMode(Ljava/lang/Object;)Z
    .locals 1

    if-eqz p1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public handleId(Ljava/lang/Object;)Z
    .locals 1

    if-eqz p1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public resetData()Ljava/lang/String;
    .locals 1

    const-string v0, "base_loader_registry_dispatcher_proxy"

    return-object v0
.end method

.method public updateFlag()I
    .locals 2

    const/16 v0, 0x17c1

    add-int/lit8 v0, v0, 0x5d

    return v0
.end method

.method public updateResult(Ljava/lang/Object;)Z
    .locals 1

    if-eqz p1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
