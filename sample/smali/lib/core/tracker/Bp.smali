.class public Llib/core/tracker/Bp;
.super Ljava/lang/Object;


# instance fields
.field private kc:Z

.field private lje1:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Llib/core/tracker/Bp;->lje1:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public encodeFlag()I
    .locals 2

    const/16 v0, 0x7172

    add-int/lit8 v0, v0, 0x5e

    return v0
.end method

.method public onIndex()I
    .locals 2

    const/16 v0, 0x5186

    add-int/lit8 v0, v0, 0x38

    return v0
.end method

.method public parseData()Ljava/lang/String;
    .locals 1

    const-string v0, "default_execution_model_provider_api_v2"

    return-object v0
.end method
