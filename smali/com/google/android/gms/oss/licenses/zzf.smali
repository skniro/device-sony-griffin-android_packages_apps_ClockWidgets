.class final Lcom/google/android/gms/oss/licenses/zzf;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/google/android/gms/tasks/OnCompleteListener;


# instance fields
.field final synthetic zza:Lcom/google/android/gms/oss/licenses/OssLicensesActivity;


# direct methods
.method constructor <init>(Lcom/google/android/gms/oss/licenses/OssLicensesActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/google/android/gms/oss/licenses/zzf;->zza:Lcom/google/android/gms/oss/licenses/OssLicensesActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onComplete(Lcom/google/android/gms/tasks/Task;)V
    .locals 5

    .line 1
    iget-object p1, p0, Lcom/google/android/gms/oss/licenses/zzf;->zza:Lcom/google/android/gms/oss/licenses/OssLicensesActivity;

    invoke-virtual {p1}, Landroid/app/Activity;->isDestroyed()Z

    move-result p1

    if-nez p1, :cond_7

    iget-object p1, p0, Lcom/google/android/gms/oss/licenses/zzf;->zza:Lcom/google/android/gms/oss/licenses/OssLicensesActivity;

    .line 2
    invoke-virtual {p1}, Landroid/app/Activity;->isFinishing()Z

    move-result p1

    if-eqz p1, :cond_0

    goto/16 :goto_0

    :cond_0
    iget-object p1, p0, Lcom/google/android/gms/oss/licenses/zzf;->zza:Lcom/google/android/gms/oss/licenses/OssLicensesActivity;

    .line 3
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/google/android/gms/oss/licenses/zzf;->zza:Lcom/google/android/gms/oss/licenses/OssLicensesActivity;

    invoke-static {v0}, Lcom/google/android/gms/oss/licenses/OssLicensesActivity;->zzd(Lcom/google/android/gms/oss/licenses/OssLicensesActivity;)Lcom/google/android/gms/tasks/Task;

    move-result-object v0

    .line 4
    invoke-virtual {v0}, Lcom/google/android/gms/tasks/Task;->isSuccessful()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p1, p0, Lcom/google/android/gms/oss/licenses/zzf;->zza:Lcom/google/android/gms/oss/licenses/OssLicensesActivity;

    invoke-static {p1}, Lcom/google/android/gms/oss/licenses/OssLicensesActivity;->zzd(Lcom/google/android/gms/oss/licenses/OssLicensesActivity;)Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    .line 5
    invoke-virtual {p1}, Lcom/google/android/gms/tasks/Task;->getResult()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    :cond_1
    iget-object v0, p0, Lcom/google/android/gms/oss/licenses/zzf;->zza:Lcom/google/android/gms/oss/licenses/OssLicensesActivity;

    .line 6
    invoke-static {v0, p1}, Lcom/google/android/gms/oss/licenses/zzd;->zza(Landroid/content/Context;Ljava/lang/String;)Lcom/google/android/gms/oss/licenses/zzc;

    move-result-object p1

    iput-object p1, v0, Lcom/google/android/gms/oss/licenses/OssLicensesActivity;->zza:Lcom/google/android/gms/oss/licenses/zzc;

    iget-object p1, p0, Lcom/google/android/gms/oss/licenses/zzf;->zza:Lcom/google/android/gms/oss/licenses/OssLicensesActivity;

    .line 7
    invoke-virtual {p1}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    iget-object v1, p0, Lcom/google/android/gms/oss/licenses/zzf;->zza:Lcom/google/android/gms/oss/licenses/OssLicensesActivity;

    iget-object v1, v1, Lcom/google/android/gms/oss/licenses/OssLicensesActivity;->zza:Lcom/google/android/gms/oss/licenses/zzc;

    .line 8
    iget-object v2, v1, Lcom/google/android/gms/oss/licenses/zzc;->zza:Landroid/content/res/Resources;

    .line 9
    iget-object v1, v1, Lcom/google/android/gms/oss/licenses/zzc;->zzb:Ljava/lang/String;

    const-string v3, "libraries_social_licenses_license_activity"

    const-string v4, "layout"

    invoke-virtual {v2, v3, v4, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 8
    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 10
    invoke-virtual {v0, v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(Lorg/xmlpull/v1/XmlPullParser;Landroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 11
    invoke-virtual {p1, v0}, Landroidx/appcompat/app/AppCompatActivity;->setContentView(Landroid/view/View;)V

    iget-object p1, p0, Lcom/google/android/gms/oss/licenses/zzf;->zza:Lcom/google/android/gms/oss/licenses/OssLicensesActivity;

    iget-object v0, p1, Lcom/google/android/gms/oss/licenses/OssLicensesActivity;->zza:Lcom/google/android/gms/oss/licenses/zzc;

    .line 12
    iget-object v1, v0, Lcom/google/android/gms/oss/licenses/zzc;->zza:Landroid/content/res/Resources;

    iget-object v0, v0, Lcom/google/android/gms/oss/licenses/zzc;->zzb:Ljava/lang/String;

    const-string v2, "license_activity_scrollview"

    const-string v3, "id"

    invoke-virtual {v1, v2, v3, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 13
    invoke-virtual {p1, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ScrollView;

    .line 14
    invoke-static {p1, v0}, Lcom/google/android/gms/oss/licenses/OssLicensesActivity;->zzi(Lcom/google/android/gms/oss/licenses/OssLicensesActivity;Landroid/widget/ScrollView;)V

    iget-object p1, p0, Lcom/google/android/gms/oss/licenses/zzf;->zza:Lcom/google/android/gms/oss/licenses/OssLicensesActivity;

    iget-object v0, p1, Lcom/google/android/gms/oss/licenses/OssLicensesActivity;->zza:Lcom/google/android/gms/oss/licenses/zzc;

    .line 15
    iget-object v1, v0, Lcom/google/android/gms/oss/licenses/zzc;->zza:Landroid/content/res/Resources;

    iget-object v0, v0, Lcom/google/android/gms/oss/licenses/zzc;->zzb:Ljava/lang/String;

    const-string v2, "license_activity_textview"

    invoke-virtual {v1, v2, v3, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 16
    invoke-virtual {p1, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 17
    invoke-static {p1, v0}, Lcom/google/android/gms/oss/licenses/OssLicensesActivity;->zzj(Lcom/google/android/gms/oss/licenses/OssLicensesActivity;Landroid/widget/TextView;)V

    iget-object p1, p0, Lcom/google/android/gms/oss/licenses/zzf;->zza:Lcom/google/android/gms/oss/licenses/OssLicensesActivity;

    invoke-static {p1}, Lcom/google/android/gms/oss/licenses/OssLicensesActivity;->zze(Lcom/google/android/gms/oss/licenses/OssLicensesActivity;)Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    .line 18
    invoke-virtual {p1}, Lcom/google/android/gms/tasks/Task;->isSuccessful()Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/google/android/gms/oss/licenses/zzf;->zza:Lcom/google/android/gms/oss/licenses/OssLicensesActivity;

    invoke-static {p1}, Lcom/google/android/gms/oss/licenses/OssLicensesActivity;->zze(Lcom/google/android/gms/oss/licenses/OssLicensesActivity;)Lcom/google/android/gms/tasks/Task;

    move-result-object v0

    .line 19
    invoke-virtual {v0}, Lcom/google/android/gms/tasks/Task;->getResult()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/google/android/gms/oss/licenses/OssLicensesActivity;->zzh(Lcom/google/android/gms/oss/licenses/OssLicensesActivity;Ljava/lang/String;)V

    :cond_2
    iget-object p1, p0, Lcom/google/android/gms/oss/licenses/zzf;->zza:Lcom/google/android/gms/oss/licenses/OssLicensesActivity;

    invoke-static {p1}, Lcom/google/android/gms/oss/licenses/OssLicensesActivity;->zzg(Lcom/google/android/gms/oss/licenses/OssLicensesActivity;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-static {p1}, Lcom/google/android/gms/oss/licenses/OssLicensesActivity;->zzg(Lcom/google/android/gms/oss/licenses/OssLicensesActivity;)Ljava/lang/String;

    move-result-object p1

    .line 20
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_4

    :cond_3
    iget-object p1, p0, Lcom/google/android/gms/oss/licenses/zzf;->zza:Lcom/google/android/gms/oss/licenses/OssLicensesActivity;

    invoke-static {p1}, Lcom/google/android/gms/oss/licenses/OssLicensesActivity;->zzf(Lcom/google/android/gms/oss/licenses/OssLicensesActivity;)Lcom/google/android/gms/internal/oss_licenses/zze;

    move-result-object v0

    .line 21
    sget v1, Lcom/google/android/gms/oss/licenses/R$raw;->keep_third_party_licenses:I

    .line 22
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/oss_licenses/zzf;->zza(Landroid/content/Context;Lcom/google/android/gms/internal/oss_licenses/zze;I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/google/android/gms/oss/licenses/OssLicensesActivity;->zzh(Lcom/google/android/gms/oss/licenses/OssLicensesActivity;Ljava/lang/String;)V

    :cond_4
    iget-object p1, p0, Lcom/google/android/gms/oss/licenses/zzf;->zza:Lcom/google/android/gms/oss/licenses/OssLicensesActivity;

    invoke-static {p1}, Lcom/google/android/gms/oss/licenses/OssLicensesActivity;->zzg(Lcom/google/android/gms/oss/licenses/OssLicensesActivity;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_5

    .line 23
    sget v0, Lcom/google/android/gms/oss/licenses/R$string;->license_content_error:I

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/google/android/gms/oss/licenses/OssLicensesActivity;->zzh(Lcom/google/android/gms/oss/licenses/OssLicensesActivity;Ljava/lang/String;)V

    :cond_5
    iget-object p1, p0, Lcom/google/android/gms/oss/licenses/zzf;->zza:Lcom/google/android/gms/oss/licenses/OssLicensesActivity;

    invoke-static {p1}, Lcom/google/android/gms/oss/licenses/OssLicensesActivity;->zzc(Lcom/google/android/gms/oss/licenses/OssLicensesActivity;)Landroid/widget/TextView;

    move-result-object v0

    invoke-static {p1}, Lcom/google/android/gms/oss/licenses/OssLicensesActivity;->zzg(Lcom/google/android/gms/oss/licenses/OssLicensesActivity;)Ljava/lang/String;

    move-result-object p1

    .line 24
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/google/android/gms/oss/licenses/zzf;->zza:Lcom/google/android/gms/oss/licenses/OssLicensesActivity;

    invoke-static {p1}, Lcom/google/android/gms/oss/licenses/OssLicensesActivity;->zza(Lcom/google/android/gms/oss/licenses/OssLicensesActivity;)I

    move-result v0

    if-nez v0, :cond_6

    goto :goto_0

    :cond_6
    invoke-static {p1}, Lcom/google/android/gms/oss/licenses/OssLicensesActivity;->zzb(Lcom/google/android/gms/oss/licenses/OssLicensesActivity;)Landroid/widget/ScrollView;

    move-result-object p1

    new-instance v0, Lcom/google/android/gms/oss/licenses/zze;

    invoke-direct {v0, p0}, Lcom/google/android/gms/oss/licenses/zze;-><init>(Lcom/google/android/gms/oss/licenses/zzf;)V

    .line 25
    invoke-virtual {p1, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_7
    :goto_0
    return-void
.end method
