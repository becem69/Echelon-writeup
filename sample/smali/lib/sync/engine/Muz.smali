.class public Llib/sync/engine/Muz;
.super Ljava/lang/Object;


# instance fields
.field private g8pw:J

.field private ilx:Ljava/lang/String;

.field private l1:I

.field private zkfy:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public encodeValue()Ljava/lang/String;
    .locals 1

    const-string v0, "default_execution_model_provider_api_v2"

    return-object v0
.end method

.method public initResult(Ljava/lang/Object;)Z
    .locals 1

    if-eqz p1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public initVersion(Ljava/lang/Object;)Z
    .locals 1

    if-eqz p1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
