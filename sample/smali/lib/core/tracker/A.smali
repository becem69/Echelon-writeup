.class public Llib/core/tracker/A;
.super Ljava/lang/Object;


# instance fields
.field private ewpd1n:Lbase/data/PipeRunner;


# direct methods
.method public constructor <init>(Lbase/data/PipeRunner;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llib/core/tracker/A;->ewpd1n:Lbase/data/PipeRunner;

    return-void
.end method


# virtual methods
.method public checkMode()V
    .locals 2

    iget-object v0, p0, Llib/core/tracker/A;->ewpd1n:Lbase/data/PipeRunner;

    if-eqz v0, :cond_0

    const/16 v1, 0x1ba6

    add-int/lit8 v1, v1, 0x19

    :cond_0
    return-void
.end method

.method public formatToken()V
    .locals 2

    iget-object v0, p0, Llib/core/tracker/A;->ewpd1n:Lbase/data/PipeRunner;

    if-eqz v0, :cond_0

    const/16 v1, 0x6597

    add-int/lit8 v1, v1, 0x6

    :cond_0
    return-void
.end method

.method public formatType()V
    .locals 2

    iget-object v0, p0, Llib/core/tracker/A;->ewpd1n:Lbase/data/PipeRunner;

    if-eqz v0, :cond_0

    const/16 v1, 0x2b08

    add-int/lit8 v1, v1, 0x8

    :cond_0
    return-void
.end method

.method public parseConfig()V
    .locals 2

    iget-object v0, p0, Llib/core/tracker/A;->ewpd1n:Lbase/data/PipeRunner;

    if-eqz v0, :cond_0

    const/16 v1, 0x7d6c

    add-int/lit8 v1, v1, 0xb

    :cond_0
    return-void
.end method
