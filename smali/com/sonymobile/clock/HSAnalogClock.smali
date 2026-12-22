.class public Lcom/sonymobile/clock/HSAnalogClock;
.super Lcom/sonymobile/clock/HSClockProvider;
.source "SourceFile"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Lcom/sonymobile/clock/HSClockProvider;-><init>()V

    return-void
.end method


# virtual methods
.method protected get12HourFormat(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .line 40
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/sonymobile/advancedwidget/clock/R$string;->plain_initial_hourformat_12hour:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected getLandscapeLayout()I
    .locals 1

    .line 17
    sget v0, Lcom/sonymobile/advancedwidget/clock/R$layout;->homescreen_clock_analog_land:I

    return v0
.end method

.method protected getLandscapeLayoutLightBg()I
    .locals 1

    .line 23
    sget v0, Lcom/sonymobile/advancedwidget/clock/R$layout;->homescreen_clock_analog_land_lightbg:I

    return v0
.end method

.method protected getPortraitLayout()I
    .locals 1

    .line 29
    sget v0, Lcom/sonymobile/advancedwidget/clock/R$layout;->homescreen_clock_analog:I

    return v0
.end method

.method protected getPortraitLayoutLightBg()I
    .locals 1

    .line 35
    sget v0, Lcom/sonymobile/advancedwidget/clock/R$layout;->homescreen_clock_analog_lightbg:I

    return v0
.end method
