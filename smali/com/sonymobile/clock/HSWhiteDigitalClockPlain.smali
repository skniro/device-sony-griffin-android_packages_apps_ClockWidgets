.class public Lcom/sonymobile/clock/HSWhiteDigitalClockPlain;
.super Lcom/sonymobile/clock/HSClockProvider;
.source "SourceFile"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Lcom/sonymobile/clock/HSClockProvider;-><init>()V

    return-void
.end method


# virtual methods
.method protected get12HourFormat(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .line 41
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/sonymobile/advancedwidget/clock/R$string;->plain_initial_hourformat_12hour:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected getClockDigitSizeLand(Landroid/content/Context;)F
    .locals 1

    .line 46
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/sonymobile/advancedwidget/clock/R$dimen;->hs_clock_digits_size_plain_land:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p1

    return p1
.end method

.method protected getClockDigitSizePort(Landroid/content/Context;)F
    .locals 2

    .line 53
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/sonymobile/advancedwidget/clock/R$dimen;->hs_white_digital_clock_digits_size_plain:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    return v1
.end method

.method protected getLandscapeLayout()I
    .locals 1

    .line 18
    sget v0, Lcom/sonymobile/advancedwidget/clock/R$layout;->homescreen_clock_plain_land:I

    return v0
.end method

.method protected getLandscapeLayoutLightBg()I
    .locals 1

    .line 24
    sget v0, Lcom/sonymobile/advancedwidget/clock/R$layout;->homescreen_clock_plain_land_lightbg:I

    return v0
.end method

.method protected getPortraitLayout()I
    .locals 1

    .line 30
    sget v0, Lcom/sonymobile/advancedwidget/clock/R$layout;->homescreen_clock_plain:I

    return v0
.end method

.method protected getPortraitLayoutLightBg()I
    .locals 1

    .line 36
    sget v0, Lcom/sonymobile/advancedwidget/clock/R$layout;->homescreen_clock_plain_lightbg:I

    return v0
.end method
