.class public LE9/e;
.super LE9/b;
.source "SourceFile"

# interfaces
.implements Lcom/android/camera2/compat/theme/custom/cv/FilterSelectViewCV$a;


# static fields
.field private static jttBadgeCache:[Landroid/graphics/Bitmap;

.field public static final e0:[I

.field public static final f0:[F


# instance fields
.field public T:Lcom/android/camera/ui/CompareImageView;

.field public U:Lcom/android/camera/ui/SideFadingLayout;

.field public V:Landroidx/core/widget/NestedScrollView;

.field public W:Landroid/widget/TextView;

.field public X:Landroid/widget/TextView;

.field public Y:Landroid/widget/TextView;

.field public Z:Lcom/android/camera2/compat/theme/custom/lc/looks/FilterSelectViewLC;

.field public a0:LE9/c;

.field public b0:Z

.field public c0:I

.field public d0:Lcom/android/camera/data/data/d;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/high16 v0, -0x67000000

    const/4 v1, 0x0

    const/high16 v2, -0x1000000

    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    sput-object v0, LE9/e;->e0:[I

    const/4 v0, 0x3

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    sput-object v0, LE9/e;->f0:[F

    return-void

    :array_0
    .array-data 4
        0x0
        0x3e99999a    # 0.3f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, LE9/b;-><init>()V

    return-void
.end method


# virtual methods
.method public final Bl()V
    .locals 0

    return-void
.end method

.method public final Ds()V
    .locals 5

    iget-boolean v0, p0, LE9/b;->O:Z

    if-eqz v0, :cond_0

    goto/16 :goto_2

    :cond_0
    invoke-static {}, Lh2/a;->g()Lv2/T;

    move-result-object v0

    iget v1, v0, Lv2/T;->u:I

    invoke-virtual {v0, v1}, Lv2/T;->D(I)I

    move-result v0

    iput v0, p0, LE9/b;->P:I

    invoke-static {}, Lh2/a;->j()Lw2/C0;

    move-result-object v0

    const-class v1, Lw2/j0;

    invoke-virtual {v0, v1}, Lii/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lw2/j0;

    const-string v1, "16"

    invoke-virtual {v0, v1}, Lw2/j0;->s(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, LE9/e;->b0:Z

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "initData: isVideo = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, LE9/e;->b0:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mCurrentMode = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, LE9/b;->P:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    const-string v3, "LcLooksFilterDescFragment"

    invoke-static {v3, v0, v2}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-boolean v0, p0, LE9/e;->b0:Z

    if-eqz v0, :cond_2

    iget v0, p0, LE9/b;->P:I

    invoke-static {v0}, Ls2/F;->q(I)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lh2/a;->a()Ls2/m1;

    move-result-object v0

    const-class v2, Ls2/F;

    invoke-virtual {v0, v2}, Lii/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/camera/data/data/c;

    goto :goto_0

    :cond_1
    invoke-static {}, Lh2/a;->j()Lw2/C0;

    move-result-object v0

    const-class v2, Lw2/b0;

    invoke-virtual {v0, v2}, Lii/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/camera/data/data/c;

    :goto_0
    iput-object v0, p0, LE9/b;->Q:Lcom/android/camera/data/data/c;

    goto :goto_1

    :cond_2
    sget-object v0, Ls2/t;->e:Ljava/util/List;

    invoke-static {}, Lh2/a;->a()Ls2/m1;

    move-result-object v0

    const-class v2, Ls2/t;

    invoke-virtual {v0, v2}, Lii/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/camera/data/data/c;

    iput-object v0, p0, LE9/b;->Q:Lcom/android/camera/data/data/c;

    :goto_1
    iget-object v0, p0, LE9/b;->Q:Lcom/android/camera/data/data/c;

    if-eqz v0, :cond_3

    check-cast v0, Ls2/a;

    iget v2, p0, LE9/b;->P:I

    invoke-interface {v0, v2}, Ls2/o1;->f(I)V

    iget-object v0, p0, LE9/b;->Q:Lcom/android/camera/data/data/c;

    invoke-virtual {v0}, Lcom/android/camera/data/data/c;->getItems()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, LE9/b;->R:Ljava/util/List;

    iget-object v0, p0, LE9/b;->Q:Lcom/android/camera/data/data/c;

    iget v2, p0, LE9/b;->P:I

    invoke-virtual {v0, v2}, Lcom/android/camera/data/data/c;->getComponentValue(I)Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, LE9/b;->R:Ljava/util/List;

    invoke-static {v0, v2}, LE9/b;->Cs(Ljava/lang/String;Ljava/util/List;)I

    move-result v2

    iput v2, p0, LE9/e;->c0:I

    iget-object v4, p0, LE9/b;->R:Ljava/util/List;

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/camera/data/data/d;

    iput-object v2, p0, LE9/e;->d0:Lcom/android/camera/data/data/d;

    const-string v2, "initData: currentValue = "

    const-string v4, ", index "

    invoke-static {v2, v0, v4}, LF1/l2;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, LE9/e;->c0:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v3, v0, v1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, LE9/b;->O:Z

    :cond_3
    :goto_2
    return-void
.end method

.method public final Es()V
    .locals 1

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, LE9/e;->Hs(Z)V

    return-void
.end method

.method public final Fs()V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, LE9/e;->Hs(Z)V

    return-void
.end method

.method public final Gs()V
    .locals 5

    iget-object v0, p0, LE9/e;->d0:Lcom/android/camera/data/data/d;

    if-eqz v0, :cond_5

    iget-object v0, p0, LE9/b;->R:Ljava/util/List;

    if-eqz v0, :cond_5

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_3

    :cond_0
    iget-object v0, p0, LE9/b;->t:Landroid/widget/TextView;

    iget-object v1, p0, LE9/e;->d0:Lcom/android/camera/data/data/d;

    iget v2, v1, Lcom/android/camera/data/data/d;->l:I

    invoke-static {v2}, Lcom/android/camera/fragment/d;->customNameForRes(I)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :jtt_e_tstd

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :jtt_e_tdone

    :jtt_e_tstd
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(I)V

    :jtt_e_tdone
    iget-object v0, p0, LE9/b;->H:Landroid/widget/ImageView;

    iget-object v1, p0, LE9/e;->d0:Lcom/android/camera/data/data/d;

    invoke-static {v0, v1}, LE9/e;->bindCustomBadge(Landroid/widget/ImageView;Lcom/android/camera/data/data/d;)Z

    move-result v2

    if-nez v2, :jtt_e_idone

    iget v1, v1, Lcom/android/camera/data/data/d;->k:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    :jtt_e_idone

    iget-object v0, p0, LE9/e;->X:Landroid/widget/TextView;

    iget v1, p0, LE9/e;->c0:I

    const/4 v2, 0x4

    const/4 v3, 0x0

    if-nez v1, :cond_1

    move v1, v2

    goto :goto_0

    :cond_1
    move v1, v3

    :goto_0
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, LE9/e;->Y:Landroid/widget/TextView;

    iget v1, p0, LE9/e;->c0:I

    if-nez v1, :cond_2

    goto :goto_1

    :cond_2
    move v2, v3

    :goto_1
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, LE9/e;->a0:LE9/c;

    iget-object v1, p0, LE9/e;->d0:Lcom/android/camera/data/data/d;

    iget-object v1, v1, Lcom/android/camera/data/data/d;->q:Ljava/util/ArrayList;

    if-nez v1, :cond_3

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_2

    :cond_3
    iget-object v2, v0, LE9/c;->b:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$g;->notifyDataSetChanged()V

    :goto_2
    iget-object v0, p0, LE9/e;->Z:Lcom/android/camera2/compat/theme/custom/lc/looks/FilterSelectViewLC;

    iput-object p0, v0, Lcom/android/camera2/compat/theme/custom/cv/FilterSelectViewCV;->d:Lcom/android/camera2/compat/theme/custom/cv/FilterSelectViewCV$a;

    iput v3, v0, Lcom/android/camera2/compat/theme/custom/cv/FilterSelectViewCV;->b:I

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "init mItems = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v0, Lcom/android/camera2/compat/theme/custom/cv/FilterSelectViewCV;->a:Ljava/util/List;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "mCurIndex = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, v0, Lcom/android/camera2/compat/theme/custom/cv/FilterSelectViewCV;->b:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v1, v3, [Ljava/lang/Object;

    const-string v2, "FilterSelectViewLC"

    invoke-static {v2, v0, v1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, LE9/e;->d0:Lcom/android/camera/data/data/d;

    iget-object v0, v0, Lcom/android/camera/data/data/d;->r:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iget-object v1, p0, LE9/e;->T:Lcom/android/camera/ui/CompareImageView;

    iget-object v2, p0, LE9/e;->d0:Lcom/android/camera/data/data/d;

    iget-object v2, v2, Lcom/android/camera/data/data/d;->p:Ljava/util/ArrayList;

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    iget-boolean v4, p0, LE9/e;->b0:Z

    if-eqz v4, :cond_4

    and-int/lit16 v0, v0, 0xff

    :cond_4
    iget v4, p0, LE9/b;->P:I

    invoke-virtual {v1, v2, v0, v4}, Lcom/android/camera/ui/CompareImageView;->a(III)V

    iput v3, p0, LE9/b;->S:I

    iget-object v0, p0, LE9/e;->W:Landroid/widget/TextView;

    iget-object v1, p0, LE9/e;->d0:Lcom/android/camera/data/data/d;

    iget v2, v1, Lcom/android/camera/data/data/d;->l:I

    invoke-static {v2}, LE9/e;->customDescForRes(I)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :jtt_e_dstd

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :jtt_e_ddone

    :jtt_e_dstd
    iget-object v1, v1, Lcom/android/camera/data/data/d;->w:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :jtt_e_ddone

    iget-object v0, p0, LE9/b;->R:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget v1, p0, LE9/e;->c0:I

    const/4 v2, 0x1

    invoke-static {v1, v2, v0, v0}, LO0/o;->a(IIII)I

    move-result v1

    iget-object v3, p0, LE9/b;->L:Landroid/widget/ImageView;

    iget-object v4, p0, LE9/b;->R:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/camera/data/data/d;

    invoke-static {v3, v1}, LE9/e;->bindCustomBadge(Landroid/widget/ImageView;Lcom/android/camera/data/data/d;)Z

    move-result v4

    if-nez v4, :jtt_e_p1done

    iget v1, v1, Lcom/android/camera/data/data/d;->k:I

    invoke-virtual {v3, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    :jtt_e_p1done
    iget v1, p0, LE9/e;->c0:I

    add-int/2addr v1, v2

    rem-int/2addr v1, v0

    iget-object v0, p0, LE9/b;->N:Landroid/widget/ImageView;

    iget-object p0, p0, LE9/b;->R:Ljava/util/List;

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/camera/data/data/d;

    invoke-static {v0, p0}, LE9/e;->bindCustomBadge(Landroid/widget/ImageView;Lcom/android/camera/data/data/d;)Z

    move-result v1

    if-nez v1, :jtt_e_p2done

    iget p0, p0, Lcom/android/camera/data/data/d;->k:I

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setImageResource(I)V

    :jtt_e_p2done

    :cond_5
    :goto_3
    return-void
.end method

.method public final Hs(Z)V
    .locals 2

    invoke-static {}, LX6/c;->b()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-static {}, LX6/c;->g()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    iget-object v0, p0, LE9/b;->R:Ljava/util/List;

    if-eqz v0, :cond_3

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    iget-object v0, p0, LE9/b;->R:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-eqz p1, :cond_2

    iget p1, p0, LE9/e;->c0:I

    add-int/2addr p1, v1

    rem-int/2addr p1, v0

    goto :goto_0

    :cond_2
    iget p1, p0, LE9/e;->c0:I

    invoke-static {p1, v1, v0, v0}, LO0/o;->a(IIII)I

    move-result p1

    :goto_0
    iput p1, p0, LE9/e;->c0:I

    iget-object v0, p0, LE9/b;->R:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/camera/data/data/d;

    iput-object p1, p0, LE9/e;->d0:Lcom/android/camera/data/data/d;

    invoke-virtual {p0}, LE9/e;->Gs()V

    :cond_3
    :goto_1
    return-void
.end method

.method public final ae()Z
    .locals 0

    invoke-static {}, LX6/c;->b()Z

    move-result p0

    if-nez p0, :cond_0

    invoke-static {}, LX6/c;->g()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public final initView(Landroid/view/View;)V
    .locals 9

    invoke-super {p0, p1}, LE9/b;->initView(Landroid/view/View;)V

    const v0, 0x7f0b0617

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewStub;

    const v1, 0x7f0e0139

    invoke-virtual {v0, v1}, Landroid/view/ViewStub;->setLayoutResource(I)V

    invoke-virtual {v0}, Landroid/view/ViewStub;->inflate()Landroid/view/View;

    const v0, 0x7f0b0606

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, LE9/e;->X:Landroid/widget/TextView;

    const v0, 0x7f0b0604

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, LE9/e;->Y:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0708f3

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iget-object v1, p0, LE9/e;->X:Landroid/widget/TextView;

    int-to-float v0, v0

    const/4 v2, 0x0

    const v3, 0x7f060031

    invoke-virtual {v1, v0, v2, v2, v3}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    iget-object v1, p0, LE9/e;->Y:Landroid/widget/TextView;

    invoke-virtual {v1, v0, v2, v2, v3}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    const v0, 0x7f0b0605

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/CompareImageView;

    iput-object v0, p0, LE9/e;->T:Lcom/android/camera/ui/CompareImageView;

    const v1, 0x7f0808fa

    invoke-virtual {v0, v1}, Lcom/android/camera/ui/CompareImageView;->setHandelDrawable(I)V

    const v0, 0x7f0b060c

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/SideFadingSpringBackLayout;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0708f0

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    int-to-float v2, v1

    sget-object v3, LE9/e;->e0:[I

    sget-object v4, LE9/e;->f0:[F

    move v5, v2

    move-object v6, v3

    move-object v7, v4

    invoke-static/range {v2 .. v7}, Lcom/android/camera/ui/g$b;->b(F[I[FF[I[F)Lcom/android/camera/ui/g;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/camera/ui/SideFadingSpringBackLayout;->setStyle(Lcom/android/camera/ui/g;)V

    const v0, 0x7f0b060b

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera2/compat/theme/custom/lc/looks/FilterSelectViewLC;

    iput-object v0, p0, LE9/e;->Z:Lcom/android/camera2/compat/theme/custom/lc/looks/FilterSelectViewLC;

    new-instance v0, LE9/c;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0}, Landroidx/recyclerview/widget/RecyclerView$g;-><init>()V

    iput-object v1, v0, LE9/c;->c:Landroid/content/Context;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, LE9/c;->b:Ljava/util/ArrayList;

    iput-object v0, p0, LE9/e;->a0:LE9/c;

    iput-object p0, v0, LE9/c;->a:LE9/e;

    iget-object v1, p0, LE9/e;->Z:Lcom/android/camera2/compat/theme/custom/lc/looks/FilterSelectViewLC;

    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$g;)V

    new-instance v0, Landroidx/recyclerview/widget/h;

    invoke-direct {v0}, Landroidx/recyclerview/widget/h;-><init>()V

    const-wide/16 v1, 0xfa

    iput-wide v1, v0, Landroidx/recyclerview/widget/RecyclerView$l;->f:J

    iput-wide v1, v0, Landroidx/recyclerview/widget/RecyclerView$l;->e:J

    iput-wide v1, v0, Landroidx/recyclerview/widget/RecyclerView$l;->c:J

    iget-object v1, p0, LE9/e;->Z:Lcom/android/camera2/compat/theme/custom/lc/looks/FilterSelectViewLC;

    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setItemAnimator(Landroidx/recyclerview/widget/RecyclerView$l;)V

    const v0, 0x7f0b0609

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/SideFadingLayout;

    iput-object v0, p0, LE9/e;->U:Lcom/android/camera/ui/SideFadingLayout;

    const v0, 0x7f0b0608

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/core/widget/NestedScrollView;

    iput-object v0, p0, LE9/e;->V:Landroidx/core/widget/NestedScrollView;

    const v0, 0x7f0b0607

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, LE9/e;->W:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0708ec

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    int-to-float p1, p1

    iget-object v0, p0, LE9/e;->U:Lcom/android/camera/ui/SideFadingLayout;

    move v6, p1

    move-object v7, v3

    move-object v8, v4

    move-object v5, v4

    move-object v4, v3

    move v3, p1

    invoke-static/range {v3 .. v8}, Lcom/android/camera/ui/g$b;->f(F[I[FF[I[F)Lcom/android/camera/ui/g;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/camera/ui/SideFadingLayout;->setStyle(Lcom/android/camera/ui/g;)V

    iget-object p1, p0, LE9/e;->U:Lcom/android/camera/ui/SideFadingLayout;

    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Lcom/android/camera/ui/SideFadingLayout;->setIgnoreSide(I)V

    iget-object p1, p0, LE9/e;->V:Landroidx/core/widget/NestedScrollView;

    new-instance v0, LE9/d;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, LE9/d;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {p1, v0}, Landroidx/core/widget/NestedScrollView;->setOnScrollChangeListener(Landroidx/core/widget/NestedScrollView$d;)V

    invoke-virtual {p0}, LE9/e;->Gs()V

    return-void
.end method

.method public final onClick(Landroid/view/View;)V
    .locals 6

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "LcLooksFilterDescFragment"

    const-string v3, "onClick: "

    invoke-static {v2, v3, v1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v1, p0, LE9/e;->Z:Lcom/android/camera2/compat/theme/custom/lc/looks/FilterSelectViewLC;

    invoke-virtual {v1}, Landroid/view/View;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object v1, p0, LE9/b;->Q:Lcom/android/camera/data/data/c;

    if-eqz v1, :cond_3

    iget-object v1, p0, LE9/b;->R:Ljava/util/List;

    if-eqz v1, :cond_3

    invoke-static {}, LX6/c;->b()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    if-nez v1, :cond_1

    invoke-super {p0, p1}, LE9/b;->onClick(Landroid/view/View;)V

    return-void

    :cond_1
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "click to change index, mCurIndex = "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v4, p0, LE9/b;->S:I

    const-string v5, ", newIndex = "

    invoke-static {v4, v1, v5, v3}, LM4/t;->e(IILjava/lang/String;Ljava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object v3

    new-array v4, v0, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget v2, p0, LE9/b;->S:I

    if-ne v2, v1, :cond_2

    sget-object v0, LF1/x2;->f:LF1/x2;

    iget-boolean v0, v0, LF1/x2;->d:Z

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->isAdded()Z

    move-result p0

    if-eqz p0, :cond_3

    const p0, 0x8000

    invoke-virtual {p1, p0}, Landroid/view/View;->sendAccessibilityEvent(I)V

    return-void

    :cond_2
    iget-object v2, p0, LE9/e;->Z:Lcom/android/camera2/compat/theme/custom/lc/looks/FilterSelectViewLC;

    invoke-virtual {v2}, Lcom/android/camera2/compat/theme/custom/cv/FilterSelectViewCV;->getSnapHelper()Landroidx/recyclerview/widget/J;

    move-result-object v2

    if-eqz v2, :cond_3

    iget-object v3, p0, LE9/e;->Z:Lcom/android/camera2/compat/theme/custom/lc/looks/FilterSelectViewLC;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lcom/android/camera2/compat/theme/custom/cv/FilterSelectViewCV;->setOnclickStatus(Z)V

    iget-object v3, p0, LE9/e;->Z:Lcom/android/camera2/compat/theme/custom/lc/looks/FilterSelectViewLC;

    invoke-virtual {v3}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v3

    invoke-virtual {v2, v3, p1}, Landroidx/recyclerview/widget/J;->calculateDistanceToFinalSnap(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;Landroid/view/View;)[I

    move-result-object p1

    iget-object v2, p0, LE9/e;->Z:Lcom/android/camera2/compat/theme/custom/lc/looks/FilterSelectViewLC;

    aget v0, p1, v0

    aget p1, p1, v4

    new-instance v3, Lkz/g;

    invoke-direct {v3}, Lkz/g;-><init>()V

    invoke-virtual {v2, v0, p1, v3}, Landroidx/recyclerview/widget/RecyclerView;->smoothScrollBy(IILandroid/view/animation/Interpolator;)V

    sub-int/2addr v1, v4

    invoke-virtual {p0, v1, v4}, LE9/e;->ua(IZ)V

    :cond_3
    :goto_0
    return-void
.end method

.method public final pm()I
    .locals 0

    iget p0, p0, LE9/b;->S:I

    return p0
.end method

.method public final ua(IZ)V
    .locals 3

    const-string v0, "onFilterItemSelected: index = "

    const-string v1, ", fromClick = "

    const-string v2, ", mCurrentMode = "

    invoke-static {v0, p2, v1, p1, v2}, LF1/S;->d(Ljava/lang/String;ZLjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget v0, p0, LE9/b;->P:I

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", DataRepository.dataItemGlobal().getCurrentMode() = "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lh2/a;->g()Lv2/T;

    move-result-object v0

    iget v1, v0, Lv2/T;->u:I

    invoke-virtual {v0, v1}, Lv2/T;->D(I)I

    move-result v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "LcLooksFilterDescFragment"

    invoke-static {v0, p2}, Lcom/android/camera/log/LogU;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p2, p0, LE9/b;->Q:Lcom/android/camera/data/data/c;

    if-nez p2, :cond_0

    return-void

    :cond_0
    iget-object p2, p0, LE9/e;->d0:Lcom/android/camera/data/data/d;

    iget-object p2, p2, Lcom/android/camera/data/data/d;->r:Ljava/lang/String;

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    iget-object v0, p0, LE9/e;->T:Lcom/android/camera/ui/CompareImageView;

    iget-object v1, p0, LE9/e;->d0:Lcom/android/camera/data/data/d;

    iget-object v1, v1, Lcom/android/camera/data/data/d;->p:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iget-boolean v2, p0, LE9/e;->b0:Z

    if-eqz v2, :cond_1

    and-int/lit16 p2, p2, 0xff

    :cond_1
    iget v2, p0, LE9/b;->P:I

    invoke-virtual {v0, v1, p2, v2}, Lcom/android/camera/ui/CompareImageView;->a(III)V

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, LE9/b;->S:I

    return-void
.end method

.method public final updateView(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 1

    new-instance p1, Lcom/android/camera/fragment/beauty/LinearLayoutManagerWrapper;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object p2

    const-string v0, "lc_filter_list"

    invoke-direct {p1, p2, v0}, Lcom/android/camera/fragment/beauty/LinearLayoutManagerWrapper;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/LinearLayoutManager;->setOrientation(I)V

    iget-object p0, p0, LE9/e;->Z:Lcom/android/camera2/compat/theme/custom/lc/looks/FilterSelectViewLC;

    invoke-virtual {p0, p1}, Lcom/android/camera2/compat/theme/custom/cv/FilterSelectViewCV;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    return-void
.end method

.method public static customDescForRes(I)Ljava/lang/String;
    .locals 1

    const v0, 0x7f140522

    if-ne p0, v0, :jtt_d1

    const-string v0, "Inspired by Leica M3 & Monopan 50 film. Crisp orthopanchromatic monochrome with deep blacks, expressive midtones, and classic silver-halide grain. Ideal for street photography and high-contrast architecture."

    return-object v0

    :jtt_d1
    const v0, 0x7f1404de

    if-ne p0, v0, :jtt_d2

    const-string v0, "Emulates the iconic Kodak KAF-18500 CCD sensor of the Leica M9. Rich reds, luminous warm highlights, punchy micro-contrast, and subtle organic texture. Great for golden hour and portraits."

    return-object v0

    :jtt_d2
    const v0, 0x7f140540

    if-ne p0, v0, :jtt_d3

    const-string v0, "Clean modern Leica CMOS color science inspired by the M10-R. Natural skin tones, balanced shadow roll-off, and grain-free clarity for everyday documentary and travel."

    return-object v0

    :jtt_d3
    const v0, 0x7f14049c

    if-ne p0, v0, :jtt_d4

    const-string v0, "Inspired by Kodak Portra 400 negative film. Warm pastel highlights, flattering natural skin tones, gently lifted shadows, and smooth 400-speed grain. Ideal for portraits and daylight lifestyle."

    return-object v0

    :jtt_d4
    const v0, 0x7f14049f

    if-ne p0, v0, :jtt_d5

    const-string v0, "Inspired by CineStill 800T tungsten motion picture film. Cool cyan shadows, glowing warm highlights, and gritty ISO 800 film grain. Best for night streets, neon signs, and dusk lighting."

    return-object v0

    :jtt_d5
    const v0, 0x7f1404a2

    if-ne p0, v0, :jtt_dnone

    const-string v0, "Inspired by Fujifilm Classic Chrome documentary film. Muted warm saturation, deep shadow contrast, rich blues, and fine documentary grain. Great for street, overcast days, and editorial shots."

    return-object v0

    :jtt_dnone
    const/4 v0, 0x0

    return-object v0
.end method

.method public static getCustomBadgeBitmap(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;
    .locals 9

    const/4 v0, 0x0

    if-nez p0, :jtt_gb_chk

    return-object v0

    :jtt_gb_chk
    const v1, 0x7f140522

    if-eq p1, v1, :jtt_gb0

    const v1, 0x7f080244

    if-ne p1, v1, :jtt_gb1

    :jtt_gb0
    const/4 v2, 0x0

    const-string v3, "LEICA"

    const-string v4, "M3"

    goto :jtt_gb_draw

    :jtt_gb1
    const v1, 0x7f1404de

    if-eq p1, v1, :jtt_gb1_hit

    const v1, 0x7f0810cb

    if-ne p1, v1, :jtt_gb2

    :jtt_gb1_hit
    const/4 v2, 0x1

    const-string v3, "LEICA"

    const-string v4, "M9"

    goto :jtt_gb_draw

    :jtt_gb2
    const v1, 0x7f140540

    if-eq p1, v1, :jtt_gb2_hit

    const v1, 0x7f080249

    if-ne p1, v1, :jtt_gb3

    :jtt_gb2_hit
    const/4 v2, 0x2

    const-string v3, "LEICA"

    const-string v4, "M10R"

    goto :jtt_gb_draw

    :jtt_gb3
    const v1, 0x7f14049c

    if-eq p1, v1, :jtt_gb3_hit

    const v1, 0x7f080b7a

    if-ne p1, v1, :jtt_gb4

    :jtt_gb3_hit
    const/4 v2, 0x3

    const-string v3, "FILM"

    const-string v4, "P400"

    goto :jtt_gb_draw

    :jtt_gb4
    const v1, 0x7f14049f

    if-eq p1, v1, :jtt_gb4_hit

    const v1, 0x7f080217

    if-ne p1, v1, :jtt_gb5

    :jtt_gb4_hit
    const/4 v2, 0x4

    const-string v3, "FILM"

    const-string v4, "800T"

    goto :jtt_gb_draw

    :jtt_gb5
    const v1, 0x7f1404a2

    if-eq p1, v1, :jtt_gb5_hit

    const v1, 0x7f08021a

    if-ne p1, v1, :jtt_gb_none

    :jtt_gb5_hit
    const/4 v2, 0x5

    const-string v3, "FILM"

    const-string v4, "CHRM"

    :jtt_gb_draw
    sget-object v5, LE9/e;->jttBadgeCache:[Landroid/graphics/Bitmap;

    if-nez v5, :jtt_gb_hascache

    const/4 v5, 0x6

    new-array v5, v5, [Landroid/graphics/Bitmap;

    sput-object v5, LE9/e;->jttBadgeCache:[Landroid/graphics/Bitmap;

    :jtt_gb_hascache
    aget-object v6, v5, v2

    if-nez v6, :jtt_gb_ret

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v6

    iget v6, v6, Landroid/util/DisplayMetrics;->density:F

    const/high16 v7, 0x42100000    # 36.0f

    mul-float/2addr v7, v6

    float-to-int v7, v7

    const/16 v8, 0x24

    if-ge v7, v8, :jtt_gb_szok

    move v7, v8

    :jtt_gb_szok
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

    :jtt_gb_ret
    return-object v6

    :jtt_gb_none
    return-object v0
.end method

.method public static bindCustomBadge(Landroid/widget/ImageView;Lcom/android/camera/data/data/d;)Z
    .locals 2

    const/4 v0, 0x0

    if-eqz p0, :jtt_bb_ret

    if-eqz p1, :jtt_bb_ret

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iget p1, p1, Lcom/android/camera/data/data/d;->l:I

    invoke-static {v1, p1}, LE9/e;->getCustomBadgeBitmap(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v1

    if-eqz v1, :jtt_bb_ret

    invoke-virtual {p0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    const/4 v0, 0x1

    :jtt_bb_ret
    return v0
.end method

.method public static customBadgeDrawable(Landroid/content/res/Resources;I)Landroid/graphics/drawable/Drawable;
    .locals 1

    invoke-static {p0, p1}, LE9/e;->getCustomBadgeBitmap(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :jtt_cd_none

    new-instance p1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-direct {p1, p0, v0}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    return-object p1

    :jtt_cd_none
    const/4 p0, 0x0

    return-object p0
.end method
