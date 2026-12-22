.class public abstract synthetic Lcom/sonymobile/clock/CompatUtils$$ExternalSyntheticApiModelOutline0;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static bridge synthetic m(Landroid/os/UserManager;Landroid/os/UserHandle;)Z
    .locals 0

    .line 0
    invoke-virtual {p0, p1}, Landroid/os/UserManager;->isUserUnlocked(Landroid/os/UserHandle;)Z

    move-result p0

    return p0
.end method
