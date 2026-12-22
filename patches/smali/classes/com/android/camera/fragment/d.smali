.class public abstract Lcom/android/camera/fragment/d;
.super Landroidx/recyclerview/widget/RecyclerView$g;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/fragment/d$b;,
        Lcom/android/camera/fragment/d$f;,
        Lcom/android/camera/fragment/d$e;,
        Lcom/android/camera/fragment/d$d;,
        Lcom/android/camera/fragment/d$c;
    }
.end annotation


# static fields
.field private static jttBadgeCache:[Landroid/graphics/Bitmap;


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Landroid/view/LayoutInflater;

.field public c:I

.field public d:Landroid/view/View$OnClickListener;

.field public e:Lcom/android/camera/fragment/t;

.field public f:Ljava/util/ArrayList;

.field public final g:Z

.field public h:Z

.field public final i:Ly4/z;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/android/camera/data/data/c;Z)V
    .locals 1

    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$g;-><init>()V

    iput-object p1, p0, Lcom/android/camera/fragment/d;->a:Landroid/content/Context;

    new-instance v0, Ljava/util/ArrayList;

    invoke-virtual {p2}, Lcom/android/camera/data/data/c;->getItems()Ljava/util/List;

    move-result-object p2

    invoke-direct {v0, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lcom/android/camera/fragment/d;->f:Ljava/util/ArrayList;

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/fragment/d;->b:Landroid/view/LayoutInflater;

    iput-boolean p3, p0, Lcom/android/camera/fragment/d;->g:Z

    sget-object p1, Ls9/a;->a:Ls9/b;

    invoke-interface {p1}, Ls9/b;->a()Lt9/w;

    move-result-object p1

    invoke-interface {p1}, Lt9/w;->c()Ly4/z;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/fragment/d;->i:Ly4/z;

    return-void
.end method

.method public static y(Landroid/view/View;Ljava/lang/String;Lcom/android/camera/fragment/d$e;Z)V
    .locals 2

    if-nez p0, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f14094d

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    move-object p1, v0

    :goto_0
    if-eqz p3, :cond_3

    const-string p3, ", "

    invoke-static {p1, p3}, LB/c;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p3

    const v0, 0x7f140106

    invoke-virtual {p3, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    sget-object p1, LF1/x2;->f:LF1/x2;

    iget-boolean p1, p1, LF1/x2;->d:Z

    if-eqz p1, :cond_2

    new-instance p1, LF9/f;

    invoke-direct {p1, p2, p0}, LF9/f;-><init>(Lcom/android/camera/fragment/d$e;Landroid/view/View;)V

    const-wide/16 p2, 0x64

    invoke-virtual {p0, p1, p2, p3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_2
    :goto_1
    return-void

    :cond_3
    invoke-virtual {p0, p1}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public static z(Landroid/view/View;Landroid/widget/TextView;Lcom/android/camera/data/data/b;Lcom/android/camera/fragment/d$d;)V
    .locals 2

    iget-object v0, p2, Lcom/android/camera/data/data/b;->d:Ljava/lang/String;

    invoke-static {v0}, Lcom/android/camera/fragment/d;->customNameForNameId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :jtt_keep_l

    iput-object v0, p2, Lcom/android/camera/data/data/b;->l:Ljava/lang/String;

    :jtt_keep_l
    iget-object v0, p2, Lcom/android/camera/data/data/b;->l:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static {}, LVa/c;->a()Z

    move-result p0

    if-eqz p0, :cond_0

    instance-of p0, p1, Lcom/android/camera/ui/AdaptiveTextView;

    if-eqz p0, :cond_0

    check-cast p1, Lcom/android/camera/ui/AdaptiveTextView;

    iget-object p0, p2, Lcom/android/camera/data/data/b;->l:Ljava/lang/String;

    invoke-virtual {p1, p0}, Lcom/android/camera/ui/AdaptiveTextView;->setCustomText(Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_0
    iget-object p0, p2, Lcom/android/camera/data/data/b;->l:Ljava/lang/String;

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    if-eqz p3, :cond_1

    iget-object p0, p2, Lcom/android/camera/data/data/b;->l:Ljava/lang/String;

    invoke-interface {p3, p0}, Lcom/android/camera/fragment/d$d;->c(Ljava/lang/String;)V

    :cond_1
    return-void

    :cond_2
    invoke-static {p0}, Lvf/a;->a(Landroid/view/View;)Lwf/d;

    move-result-object p0

    iget-object v0, p2, Lcom/android/camera/data/data/b;->b:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lwf/d;->a(Ljava/lang/String;)Lwf/c;

    move-result-object p0

    iget-object v0, p2, Lcom/android/camera/data/data/b;->d:Ljava/lang/String;

    const-string v1, "identifier"

    invoke-static {v0, v1}, LFv/o;->h(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lwf/c;->e:Ljava/lang/String;

    iget-object v0, p2, Lcom/android/camera/data/data/b;->g:Ljava/lang/String;

    const-string v1, "default"

    invoke-static {v0, v1}, LFv/o;->h(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lwf/c;->d:Ljava/lang/String;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    const-string v1, "locale"

    invoke-static {v0, v1}, LFv/o;->h(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lwf/c;->c:Ljava/util/Locale;

    new-instance v0, LD4/s;

    invoke-direct {v0, p2, p3}, LD4/s;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object v0, p0, Lwf/c;->f:Lyf/d;

    invoke-virtual {p0, p1}, Lwf/c;->a(Landroid/widget/TextView;)V

    return-void
.end method


# virtual methods
.method public final A(Landroid/widget/ImageView;Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/android/camera/fragment/d;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/bumptech/glide/c;->d(Landroid/content/Context;)Lcom/bumptech/glide/j;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/bumptech/glide/j;->q(Ljava/lang/String;)Lcom/bumptech/glide/i;

    move-result-object p2

    invoke-virtual {p2}, LPa/a;->j()LPa/a;

    move-result-object p2

    check-cast p2, Lcom/bumptech/glide/i;

    new-instance v0, Lcom/android/camera/fragment/d$a;

    invoke-direct {v0, p0, p1}, Lcom/android/camera/fragment/d$a;-><init>(Lcom/android/camera/fragment/d;Landroid/widget/ImageView;)V

    invoke-virtual {p2, v0}, Lcom/bumptech/glide/i;->W(LPa/d;)Lcom/bumptech/glide/i;

    move-result-object p0

    const p1, 0x7f080574

    invoke-virtual {p0, p1}, LPa/a;->C(I)LPa/a;

    move-result-object p0

    check-cast p0, Lcom/bumptech/glide/i;

    invoke-virtual {p0}, Lcom/bumptech/glide/i;->e0()V

    return-void
.end method

.method public final B(Lcom/android/camera/fragment/a1;Z)V
    .locals 2

    invoke-virtual {p0}, Lcom/android/camera/fragment/d;->w()Z

    move-result p0

    sget-object v0, Lg2/e;->c:Lg2/e;

    const v1, 0x7f060b96

    invoke-virtual {v0, v1, p0}, Lg2/e;->a(IZ)I

    move-result v0

    invoke-interface {p1, v0, p0, p2}, Lcom/android/camera/fragment/a1;->i(IZZ)V

    return-void
.end method

.method public final onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$C;ILjava/util/List;)V
    .locals 1

    invoke-interface {p3}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0, p1, p2}, Landroidx/recyclerview/widget/RecyclerView$g;->onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$C;I)V

    return-void

    :cond_0
    check-cast p1, Lcom/android/camera/fragment/d$b;

    const/4 p2, 0x0

    invoke-interface {p3, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Lcom/android/camera/fragment/d$f;

    if-eqz v0, :cond_3

    invoke-interface {p3, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/android/camera/fragment/d$f;

    iget-boolean v0, p3, Lcom/android/camera/fragment/d$f;->a:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/camera/fragment/d;->e:Lcom/android/camera/fragment/t;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lcom/android/camera/fragment/d$e;->Pe()I

    move-result v0

    if-eqz v0, :cond_1

    iput-boolean p2, p3, Lcom/android/camera/fragment/d$f;->a:Z

    goto :goto_0

    :cond_1
    iget-boolean p2, p3, Lcom/android/camera/fragment/d$f;->a:Z

    if-nez p2, :cond_2

    iget-object p0, p0, Lcom/android/camera/fragment/d;->e:Lcom/android/camera/fragment/t;

    if-eqz p0, :cond_2

    invoke-interface {p0}, Lcom/android/camera/fragment/d$e;->Pe()I

    move-result p0

    if-nez p0, :cond_2

    const/4 p0, 0x1

    iput-boolean p0, p3, Lcom/android/camera/fragment/d$f;->a:Z

    :cond_2
    :goto_0
    iget-object p0, p1, Landroidx/recyclerview/widget/RecyclerView$C;->itemView:Landroid/view/View;

    iget-boolean p2, p3, Lcom/android/camera/fragment/d$f;->a:Z

    invoke-virtual {p0, p2}, Landroid/view/View;->setActivated(Z)V

    iget-object p0, p1, Lcom/android/camera/fragment/d$b;->a:Lcom/android/camera/fragment/a1;

    iget-boolean p1, p3, Lcom/android/camera/fragment/d$f;->a:Z

    invoke-interface {p0, p1}, Lcom/android/camera/fragment/a1;->k(Z)V

    :cond_3
    return-void
.end method

.method public final u(I)Ljava/lang/String;
    .locals 5
    .annotation build Lcom/android/camera/jacoco/JacocoForceIgnore;
    .end annotation

    iget-object v0, p0, Lcom/android/camera/fragment/d;->f:Ljava/util/ArrayList;

    const-string v1, ""

    const/4 v2, 0x0

    const-string v3, "EffectItemAdapter"

    if-nez v0, :cond_0

    const-string p0, "getItemText fail, getItem is null"

    new-array p1, v2, [Ljava/lang/Object;

    invoke-static {v3, p0, p1}, Lcom/android/camera/log/Log;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v1

    :cond_0
    if-lez p1, :cond_4

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-gt p1, v0, :cond_4

    iget-object v0, p0, Lcom/android/camera/fragment/d;->f:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/android/camera/fragment/d;->f:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/camera/data/data/d;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "getItemText mItems = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/camera/fragment/d;->f:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->toArray()[Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {v3, v0, v1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget v0, p1, Lcom/android/camera/data/data/d;->l:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_2

    invoke-static {v0}, Lcom/android/camera/fragment/d;->customNameForRes(I)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :jtt_orig_res

    return-object v1

    :jtt_orig_res
    iget-object p0, p0, Lcom/android/camera/fragment/d;->a:Landroid/content/Context;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    iget-object p0, p1, Lcom/android/camera/data/data/d;->o:Ljava/lang/String;

    if-eqz p0, :cond_3

    return-object p0

    :cond_3
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "can\'t find mode text."

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_4
    :goto_0
    const-string v0, "getItemText fail, pos is "

    const-string v4, ", list size = "

    invoke-static {p1, v0, v4}, LA3/C2;->d(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p0, p0, Lcom/android/camera/fragment/d;->f:Ljava/util/ArrayList;

    invoke-static {p0, p1}, LEc/a;->c(Ljava/util/ArrayList;Ljava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object p0

    new-array p1, v2, [Ljava/lang/Object;

    invoke-static {v3, p0, p1}, Lcom/android/camera/log/Log;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v1
.end method

.method public final v(Landroid/view/View;)V
    .locals 1

    const v0, 0x7f0b0481

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/android/camera/ui/NormalRoundView;

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/android/camera/fragment/d;->a:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object p0, p0, Lcom/android/camera/fragment/d;->i:Ly4/z;

    iget p0, p0, Ly4/z;->a:I

    invoke-virtual {v0, p0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {p1, p0}, Lcom/android/camera/ui/NormalRoundView;->setCornerRadius(F)V

    return-void
.end method

.method public final w()Z
    .locals 0

    iget-boolean p0, p0, Lcom/android/camera/fragment/d;->h:Z

    if-eqz p0, :cond_0

    sget-object p0, Lg2/a;->f:Lg2/a;

    invoke-virtual {p0}, Lg2/a;->i()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public final x(Landroid/view/View;IZZ)V
    .locals 2

    if-nez p1, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f14094d

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    if-lez p2, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    :cond_1
    if-eqz p3, :cond_4

    const-string p2, ", "

    invoke-static {v0, p2}, LB/c;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p3

    const v0, 0x7f140106

    invoke-virtual {p3, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    sget-object p2, LF1/x2;->f:LF1/x2;

    iget-boolean p2, p2, LF1/x2;->d:Z

    if-eqz p2, :cond_3

    new-instance p2, LU5/s;

    const/4 p3, 0x1

    invoke-direct {p2, p3, p0, p1}, LU5/s;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    if-eqz p4, :cond_2

    const-wide/16 p3, 0x1f4

    goto :goto_0

    :cond_2
    const-wide/16 p3, 0x64

    :goto_0
    invoke-virtual {p1, p2, p3, p4}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_3
    :goto_1
    return-void

    :cond_4
    invoke-virtual {p1, v0}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    return-void
.end method


.method public static customNameForNameId(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    if-eqz p0, :jtt_none

    const-string v0, "color_effect_entry_monsoon"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :jtt_n1

    const-string v0, "Leica M3"

    return-object v0

    :jtt_n1
    const-string v0, "color_effect_entry_blackgold"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :jtt_n2

    const-string v0, "Leica M9"

    return-object v0

    :jtt_n2
    const-string v0, "color_effect_entry_vivid"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :jtt_n3

    const-string v0, "Leica M10-R"

    return-object v0

    :jtt_n3
    const-string v0, "cinematic_lut_color_effect_fbld"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :jtt_n4

    const-string v0, "Portra 400"

    return-object v0

    :jtt_n4
    const-string v0, "cinematic_lut_color_effect_rh"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :jtt_n5

    const-string v0, "CineStill 800T"

    return-object v0

    :jtt_n5
    const-string v0, "cinematic_lut_color_effect_tc"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :jtt_none

    const-string v0, "Classic Chrome"

    return-object v0

    :jtt_none
    const/4 v0, 0x0

    return-object v0
.end method

.method public static customNameForRes(I)Ljava/lang/String;
    .locals 1

    const v0, 0x7f140522

    if-ne p0, v0, :jtt_r1

    const-string v0, "Leica M3"

    return-object v0

    :jtt_r1
    const v0, 0x7f1404de

    if-ne p0, v0, :jtt_r2

    const-string v0, "Leica M9"

    return-object v0

    :jtt_r2
    const v0, 0x7f140540

    if-ne p0, v0, :jtt_r3

    const-string v0, "Leica M10-R"

    return-object v0

    :jtt_r3
    const v0, 0x7f14049c

    if-ne p0, v0, :jtt_r4

    const-string v0, "Portra 400"

    return-object v0

    :jtt_r4
    const v0, 0x7f14049f

    if-ne p0, v0, :jtt_r5

    const-string v0, "CineStill 800T"

    return-object v0

    :jtt_r5
    const v0, 0x7f1404a2

    if-ne p0, v0, :jtt_rnone

    const-string v0, "Classic Chrome"

    return-object v0

    :jtt_rnone
    const/4 v0, 0x0

    return-object v0
.end method

.method public static bindCustomBadge(Landroid/widget/ImageView;Lcom/android/camera/data/data/d;)Z
    .locals 9

    const/4 v0, 0x0

    if-eqz p0, :jtt_b_ret

    if-nez p1, :jtt_b_chk

    return v0

    :jtt_b_chk
    iget v1, p1, Lcom/android/camera/data/data/d;->l:I

    const v2, 0x7f140522

    if-ne v1, v2, :jtt_b1

    const/4 v2, 0x0

    const-string v3, "LEICA"

    const-string v4, "M3"

    goto :jtt_b_draw

    :jtt_b1
    const v2, 0x7f1404de

    if-ne v1, v2, :jtt_b2

    const/4 v2, 0x1

    const-string v3, "LEICA"

    const-string v4, "M9"

    goto :jtt_b_draw

    :jtt_b2
    const v2, 0x7f140540

    if-ne v1, v2, :jtt_b3

    const/4 v2, 0x2

    const-string v3, "LEICA"

    const-string v4, "M10R"

    goto :jtt_b_draw

    :jtt_b3
    const v2, 0x7f14049c

    if-ne v1, v2, :jtt_b4

    const/4 v2, 0x3

    const-string v3, "FILM"

    const-string v4, "P400"

    goto :jtt_b_draw

    :jtt_b4
    const v2, 0x7f14049f

    if-ne v1, v2, :jtt_b5

    const/4 v2, 0x4

    const-string v3, "FILM"

    const-string v4, "800T"

    goto :jtt_b_draw

    :jtt_b5
    const v2, 0x7f1404a2

    if-ne v1, v2, :jtt_b_ret

    const/4 v2, 0x5

    const-string v3, "FILM"

    const-string v4, "CHRM"

    :jtt_b_draw
    sget-object v5, Lcom/android/camera/fragment/d;->jttBadgeCache:[Landroid/graphics/Bitmap;

    if-nez v5, :jtt_b_hascache

    const/4 v5, 0x6

    new-array v5, v5, [Landroid/graphics/Bitmap;

    sput-object v5, Lcom/android/camera/fragment/d;->jttBadgeCache:[Landroid/graphics/Bitmap;

    :jtt_b_hascache
    aget-object v6, v5, v2

    if-nez v6, :jtt_b_set

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v6

    iget v6, v6, Landroid/util/DisplayMetrics;->density:F

    const/high16 v7, 0x42100000    # 36.0f

    mul-float/2addr v7, v6

    float-to-int v7, v7

    const/16 v8, 0x24

    if-ge v7, v8, :jtt_b_szok

    move v7, v8

    :jtt_b_szok
    sget-object v8, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v7, v7, v8}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v7

    new-instance v8, Landroid/graphics/Canvas;

    invoke-direct {v8, v7}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 v1, 0x41080000    # 8.5f

    mul-float/2addr v1, v6

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    const/high16 v1, 0x41900000    # 18.0f

    mul-float/2addr v1, v6

    const/high16 p1, 0x41780000    # 15.5f

    mul-float/2addr p1, v6

    invoke-virtual {v8, v3, v1, p1, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const/high16 p1, 0x41180000    # 9.5f

    mul-float/2addr p1, v6

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    const/high16 p1, 0x41d80000    # 27.0f

    mul-float/2addr p1, v6

    invoke-virtual {v8, v4, v1, p1, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    aput-object v7, v5, v2

    move-object v6, v7

    :jtt_b_set
    invoke-virtual {p0, v6}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    const/4 v0, 0x1

    return v0

    :jtt_b_ret
    return v0
.end method
