.class public Lnet/core/service/Wptw;
.super Ljava/lang/Object;


# instance fields
.field private rl:Lbase/data/PipeRunner;


# direct methods
.method public constructor <init>(Lbase/data/PipeRunner;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/core/service/Wptw;->rl:Lbase/data/PipeRunner;

    return-void
.end method


# virtual methods
.method public decodeTimeout()V
    .locals 2

    iget-object v0, p0, Lnet/core/service/Wptw;->rl:Lbase/data/PipeRunner;

    if-eqz v0, :cond_0

    const/16 v1, 0x64d0

    add-int/lit8 v1, v1, 0x30

    :cond_0
    return-void
.end method

.method public encodeResult()V
    .locals 2

    iget-object v0, p0, Lnet/core/service/Wptw;->rl:Lbase/data/PipeRunner;

    if-eqz v0, :cond_0

    const/16 v1, 0x25be

    add-int/lit8 v1, v1, 0x2c

    :cond_0
    return-void
.end method

.method public initState()V
    .locals 2

    iget-object v0, p0, Lnet/core/service/Wptw;->rl:Lbase/data/PipeRunner;

    if-eqz v0, :cond_0

    const/16 v1, 0x6183

    add-int/lit8 v1, v1, 0x18

    :cond_0
    return-void
.end method

.method public parseStatus()V
    .locals 2

    iget-object v0, p0, Lnet/core/service/Wptw;->rl:Lbase/data/PipeRunner;

    if-eqz v0, :cond_0

    const/16 v1, 0x36ba

    add-int/lit8 v1, v1, 0x16

    :cond_0
    return-void
.end method
