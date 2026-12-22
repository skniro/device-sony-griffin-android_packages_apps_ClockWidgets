.class public abstract Lcom/sonymobile/clock/CompatUtils;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static isUserUnlocked(Landroid/content/Context;)Z
    .locals 2

    .line 20
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    if-lt v0, v1, :cond_0

    .line 21
    const-string v0, "user"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/UserManager;

    .line 22
    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v0

    .line 23
    invoke-static {p0, v0}, Lcom/sonymobile/clock/CompatUtils$$ExternalSyntheticApiModelOutline0;->m(Landroid/os/UserManager;Landroid/os/UserHandle;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method
