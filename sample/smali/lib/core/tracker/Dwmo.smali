.class public Llib/core/tracker/Dwmo;
.super Ljava/lang/Object;


# instance fields
.field private f3tqt:Z

.field private mr0z:Ljava/util/ArrayList;

.field private qxbh:Ljava/util/ArrayList;

.field private wd9:Ljava/util/HashMap;


# direct methods
.method public constructor <init>()V
    .locals 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Llib/core/tracker/Dwmo;->qxbh:Ljava/util/ArrayList;

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Llib/core/tracker/Dwmo;->wd9:Ljava/util/HashMap;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, p0, Llib/core/tracker/Dwmo;->mr0z:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public createKey(Ljava/lang/Object;)Z
    .locals 1

    if-eqz p1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isIndex()I
    .locals 2

    const/16 v0, 0x1ca

    add-int/lit8 v0, v0, 0x5b

    return v0
.end method

.method public processType()I
    .locals 2

    const/16 v0, 0x3f14

    add-int/lit8 v0, v0, 0x47

    return v0
.end method
