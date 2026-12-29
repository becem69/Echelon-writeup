.class public Llib/core/tracker/Z;
.super Ljava/lang/Object;


# instance fields
.field private c8:Lbase/data/PipeRunner;


# direct methods
.method public constructor <init>(Lbase/data/PipeRunner;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llib/core/tracker/Z;->c8:Lbase/data/PipeRunner;

    return-void
.end method


# virtual methods
.method public fetchLimit()V
    .locals 2

    iget-object v0, p0, Llib/core/tracker/Z;->c8:Lbase/data/PipeRunner;

    if-eqz v0, :cond_0

    const/16 v1, 0x7064

    add-int/lit8 v1, v1, 0x8

    :cond_0
    return-void
.end method

.method public isValue()V
    .locals 2

    iget-object v0, p0, Llib/core/tracker/Z;->c8:Lbase/data/PipeRunner;

    if-eqz v0, :cond_0

    const/16 v1, 0x4b39

    add-int/lit8 v1, v1, 0x2b

    :cond_0
    return-void
.end method

.method public parseIndex()V
    .locals 2

    iget-object v0, p0, Llib/core/tracker/Z;->c8:Lbase/data/PipeRunner;

    if-eqz v0, :cond_0

    const/16 v1, 0x52aa

    add-int/lit8 v1, v1, 0x14

    :cond_0
    return-void
.end method
