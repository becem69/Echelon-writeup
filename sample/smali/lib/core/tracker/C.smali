.class public Llib/core/tracker/C;
.super Ljava/lang/Object;


# instance fields
.field private it0h:Lbase/data/PipeRunner;


# direct methods
.method public constructor <init>(Lbase/data/PipeRunner;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llib/core/tracker/C;->it0h:Lbase/data/PipeRunner;

    return-void
.end method


# virtual methods
.method public handleToken()V
    .locals 2

    iget-object v0, p0, Llib/core/tracker/C;->it0h:Lbase/data/PipeRunner;

    if-eqz v0, :cond_0

    const/16 v1, 0xa6f

    add-int/lit8 v1, v1, 0x22

    :cond_0
    return-void
.end method

.method public resetResult()V
    .locals 2

    iget-object v0, p0, Llib/core/tracker/C;->it0h:Lbase/data/PipeRunner;

    if-eqz v0, :cond_0

    const/16 v1, 0x4e71

    add-int/lit8 v1, v1, 0x27

    :cond_0
    return-void
.end method
