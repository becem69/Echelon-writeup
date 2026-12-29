.class public final Lapp/base/TaskProvider;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public mA:Landroid/app/Activity;

.field public mN:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/base/TaskProvider;->mA:Landroid/app/Activity;

    iput-object p2, p0, Lapp/base/TaskProvider;->mN:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lapp/base/TaskProvider;->mA:Landroid/app/Activity;

    iget-object v1, p0, Lapp/base/TaskProvider;->mN:Ljava/lang/String;

    check-cast v0, Lbase/data/PipeRunner;

    invoke-virtual {v0, v1}, Lbase/data/PipeRunner;->fetchChunk(Ljava/lang/String;)V

    return-void
.end method
