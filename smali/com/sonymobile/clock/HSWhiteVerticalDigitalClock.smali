.class public Lcom/sonymobile/clock/HSWhiteVerticalDigitalClock;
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

    sget v0, Lcom/sonymobile/advancedwidget/clock/R$string;->initial_vert_hourformat_12hour:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected getAMPMFormat(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .line 61
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/sonymobile/advancedwidget/clock/R$string;->initial_vert_ampmformat_12hour:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected getClockDigitSizeLand(Landroid/content/Context;)F
    .locals 1

    .line 45
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/sonymobile/advancedwidget/clock/R$dimen;->hs_vert_clock_digits_size_land:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p1

    return p1
.end method

.method protected getClockDigitSizePort(Landroid/content/Context;)F
    .locals 1

    .line 51
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/sonymobile/advancedwidget/clock/R$dimen;->hs_vert_clock_digits_size:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p1

    return p1
.end method

.method protected getDateFormat(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .line 56
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/sonymobile/advancedwidget/clock/R$string;->vert_dateformat_homescreen:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected getLandscapeLayout()I
    .locals 1

    .line 17
    sget v0, Lcom/sonymobile/advancedwidget/clock/R$layout;->homescreen_vert_clock_land:I

    return v0
.end method

.method protected getLandscapeLayoutLightBg()I
    .locals 1

    .line 23
    sget v0, Lcom/sonymobile/advancedwidget/clock/R$layout;->homescreen_vert_clock_land_lightbg:I

    return v0
.end method

.method protected getMaxAMPMLength(Landroid/content/Context;)I
    .locals 1

    .line 66
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/sonymobile/advancedwidget/clock/R$integer;->max_vert_ampm_chars:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    return p1
.end method

.method protected getPortraitLayout()I
    .locals 1

    .line 29
    sget v0, Lcom/sonymobile/advancedwidget/clock/R$layout;->homescreen_vert_clock:I

    return v0
.end method

.method protected getPortraitLayoutLightBg()I
    .locals 1

    .line 35
    sget v0, Lcom/sonymobile/advancedwidget/clock/R$layout;->homescreen_vert_clock_lightbg:I

    return v0
.end method
