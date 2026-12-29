.class public final Lapp/base/DefaultDelegate;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public mA:Landroid/app/Activity;


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/base/DefaultDelegate;->mA:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lapp/base/DefaultDelegate;->mA:Landroid/app/Activity;

    check-cast v0, Lbase/data/PipeRunner;

    invoke-virtual {v0}, Lbase/data/PipeRunner;->attachFrame()V

    return-void
.end method
