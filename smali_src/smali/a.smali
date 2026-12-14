.class final La;
.super Ljava/lang/Object;


# static fields
.field private static a:[I

.field private static a:[[S

.field private static b:[[Ljavax/microedition/lcdui/Image;

.field static c:I

.field private static e:[I

.field private static f:I

.field private static f:[I

.field private static g:I

.field private static g:[I

.field private static h:I

.field private static k:I

.field private static l:I

.field private static m:I


# instance fields
.field a:I

.field private a:S

.field private a:Z

.field private a:[B

.field private a:[S

.field a:[[Ljavax/microedition/lcdui/Image;

.field private a:[[[I

.field b:I

.field private b:[B

.field private b:[I

.field private b:[S

.field private c:[B

.field private c:[I

.field private c:[S

.field private d:I

.field private d:[B

.field private d:[I

.field private d:[S

.field private e:I

.field private e:[B

.field private e:[S

.field private f:[B

.field private f:[S

.field private g:[B

.field private h:[B

.field private i:I

.field private i:[B

.field private j:I

.field private j:[B

.field private k:[B

.field private l:[B

.field private m:[B

.field private n:[B

.field private o:[B


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/16 v0, 0x3e80

    new-array v0, v0, [I

    sput-object v0, La;->a:[I

    const/4 v0, 0x4

    new-array v1, v0, [[Ljavax/microedition/lcdui/Image;

    sput-object v1, La;->b:[[Ljavax/microedition/lcdui/Image;

    new-array v1, v0, [[S

    sput-object v1, La;->a:[[S

    new-array v1, v0, [I

    sput-object v1, La;->e:[I

    new-array v1, v0, [I

    sput-object v1, La;->f:[I

    new-array v0, v0, [I

    sput-object v0, La;->g:[I

    const/4 v0, -0x1

    sput v0, La;->k:I

    sput v0, La;->l:I

    return-void
.end method

.method constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, La;->a:Z

    const/4 v0, -0x1

    iput v0, p0, La;->j:I

    return-void
.end method

.method constructor <init>(I)V
    .locals 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, La;->a:Z

    const/4 v1, -0x1

    iput v1, p0, La;->j:I

    :try_start_0
    div-int/lit8 v1, p1, 0x14
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v2, "/spr"

    if-gtz v1, :cond_0

    goto :goto_0

    :cond_0
    :try_start_1
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    div-int/lit8 v2, p1, 0x14

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_0
    invoke-static {v2}, Lg;->a(Ljava/lang/String;)V

    :cond_1
    :goto_1
    sget-object v1, Lg;->a:Ljava/io/DataInputStream;

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readByte()B

    move-result v1

    if-eq v1, p1, :cond_2

    sget-object v1, Lg;->a:Ljava/io/DataInputStream;

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readInt()I

    move-result v1

    if-lez v1, :cond_1

    sget-object v2, Lg;->a:Ljava/io/DataInputStream;

    int-to-long v3, v1

    invoke-virtual {v2, v3, v4}, Ljava/io/DataInputStream;->skip(J)J

    goto :goto_1

    :cond_2
    sget-object v1, Lg;->a:Ljava/io/DataInputStream;

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readInt()I

    move-result v1

    if-lez v1, :cond_3

    sget-object v1, Lg;->a:Ljava/io/DataInputStream;

    invoke-virtual {p0, v1}, La;->a(Ljava/io/DataInputStream;)V

    :cond_3
    invoke-static {}, Lg;->f()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-void

    :catch_0
    move-exception v1

    sget-object v2, Lg;->a:Ljavax/microedition/lcdui/Graphics;

    const/16 v3, 0xf0

    const/16 v4, 0x140

    const/4 v5, 0x0

    invoke-virtual {v2, v5, v5, v3, v4}, Ljavax/microedition/lcdui/Graphics;->setClip(IIII)V

    sget-object v2, Lg;->a:Ljavax/microedition/lcdui/Graphics;

    invoke-virtual {v2, v5}, Ljavax/microedition/lcdui/Graphics;->setColor(I)V

    sget-object v2, Lg;->a:Ljavax/microedition/lcdui/Graphics;

    invoke-virtual {v2, v5, v5, v0, v0}, Ljavax/microedition/lcdui/Graphics;->fillRect(IIII)V

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v2

    const-string v3, ": can\'t load image "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method constructor <init>(Ljava/io/DataInputStream;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, La;->a:Z

    const/4 v0, -0x1

    iput v0, p0, La;->j:I

    invoke-virtual {p0, p1}, La;->b(Ljava/io/DataInputStream;)V

    return-void
.end method

.method public static a(II)V
    .locals 2

    if-gez p1, :cond_0

    sget-object p1, La;->e:[I

    aget p1, p1, p0

    :cond_0
    sget-object v0, La;->g:[I

    aput p1, v0, p0

    sget-object v0, La;->a:[[S

    new-array p1, p1, [S

    aput-object p1, v0, p0

    const/4 p1, 0x0

    :goto_0
    sget-object v0, La;->a:[[S

    aget-object v0, v0, p0

    array-length v0, v0

    if-ge p1, v0, :cond_1

    sget-object v0, La;->a:[[S

    aget-object v0, v0, p0

    const/4 v1, -0x1

    aput-short v1, v0, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    sget-object p1, La;->b:[[Ljavax/microedition/lcdui/Image;

    sget-object v0, La;->e:[I

    aget v0, v0, p0

    new-array v0, v0, [Ljavax/microedition/lcdui/Image;

    aput-object v0, p1, p0

    return-void
.end method

.method static a(La;)V
    .locals 11

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    iget-object v3, p0, La;->a:[[[I

    array-length v3, v3

    if-ge v1, v3, :cond_1

    iget-object v3, p0, La;->a:[[[I

    aget-object v3, v3, v1

    array-length v3, v3

    if-ge v2, v3, :cond_0

    iget-object v2, p0, La;->a:[[[I

    aget-object v2, v2, v1

    array-length v2, v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x1

    const/4 v3, 0x1

    :goto_1
    if-ge v3, v2, :cond_8

    iput-boolean v1, p0, La;->a:Z

    const/4 v4, 0x0

    :goto_2
    iget-object v5, p0, La;->a:[[[I

    array-length v5, v5

    if-ge v4, v5, :cond_7

    iget-object v5, p0, La;->a:[[[I

    aget-object v5, v5, v4

    array-length v5, v5

    if-lez v5, :cond_6

    iget-object v5, p0, La;->a:[[[I

    aget-object v5, v5, v4

    array-length v5, v5

    if-ge v3, v5, :cond_6

    iget-object v5, p0, La;->a:[[[I

    aget-object v5, v5, v4

    aget-object v5, v5, v3

    const/4 v6, 0x0

    :goto_3
    array-length v7, v5

    const v8, 0xffffff

    if-ge v6, v7, :cond_3

    aget v7, v5, v6

    and-int/2addr v7, v8

    const v8, 0xff00ff

    if-eq v7, v8, :cond_2

    aget v7, v5, v6

    ushr-int/lit8 v7, v7, 0x18

    if-eqz v7, :cond_2

    aget v7, v5, v6

    shr-int/lit8 v7, v7, 0x10

    and-int/lit16 v7, v7, 0xff

    aget v8, v5, v6

    shr-int/lit8 v8, v8, 0x8

    and-int/lit16 v8, v8, 0xff

    aget v9, v5, v6

    and-int/lit16 v9, v9, 0xff

    if-ne v7, v8, :cond_6

    if-eq v7, v9, :cond_2

    goto :goto_6

    :cond_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    :cond_3
    iget-object v5, p0, La;->a:[[[I

    aget-object v5, v5, v4

    aget-object v5, v5, v0

    array-length v6, v5

    new-array v6, v6, [I

    const/4 v7, 0x0

    :goto_4
    array-length v9, v5

    if-ge v7, v9, :cond_5

    aget v9, v5, v7

    ushr-int/lit8 v9, v9, 0x18

    if-eqz v9, :cond_4

    iget-object v9, p0, La;->a:[[[I

    aget-object v9, v9, v4

    aget-object v9, v9, v3

    aget v9, v9, v7

    and-int/lit16 v9, v9, 0xff

    rsub-int v9, v9, 0xff

    shl-int/lit8 v9, v9, 0x18

    const/high16 v10, -0x1000000

    and-int/2addr v9, v10

    aget v10, v5, v7

    and-int/2addr v10, v8

    or-int/2addr v9, v10

    aput v9, v6, v7

    goto :goto_5

    :cond_4
    aget v9, v5, v7

    aput v9, v6, v7

    :goto_5
    add-int/lit8 v7, v7, 0x1

    goto :goto_4

    :cond_5
    iget-object v5, p0, La;->a:[[[I

    aget-object v5, v5, v4

    aput-object v6, v5, v3

    :cond_6
    :goto_6
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_2

    :cond_7
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_1

    :cond_8
    return-void
.end method

.method private a([IIIIIII)V
    .locals 9

    iget-object v0, p0, La;->h:[B

    const/4 v1, 0x3

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x2

    if-eqz v0, :cond_2

    iget-object v0, p0, La;->b:[S

    aget-short v0, v0, p2

    shl-int/2addr v0, v4

    iget-object v5, p0, La;->h:[B

    array-length v5, v5

    if-ge v0, v5, :cond_2

    iget-object v0, p0, La;->h:[B

    iget-object v5, p0, La;->b:[S

    aget-short v5, v5, p2

    shl-int/2addr v5, v4

    aget-byte v0, v0, v5

    iget-object v5, p0, La;->h:[B

    iget-object v6, p0, La;->b:[S

    aget-short v6, v6, p2

    shl-int/2addr v6, v4

    add-int/2addr v6, v3

    aget-byte v5, v5, v6

    iget-object v6, p0, La;->h:[B

    iget-object v7, p0, La;->b:[S

    aget-short v7, v7, p2

    shl-int/2addr v7, v4

    add-int/2addr v7, v4

    aget-byte v6, v6, v7

    and-int/lit16 v6, v6, 0xff

    iget-object v7, p0, La;->h:[B

    iget-object v8, p0, La;->b:[S

    aget-short p2, v8, p2

    shl-int/2addr p2, v4

    add-int/2addr p2, v1

    aget-byte p2, v7, p2

    and-int/lit16 p2, p2, 0xff

    and-int/lit8 v7, p5, 0x1

    if-eqz v7, :cond_0

    add-int/2addr v0, v6

    add-int/2addr p6, v0

    goto :goto_0

    :cond_0
    sub-int/2addr p6, v0

    :goto_0
    and-int/2addr p5, v4

    if-eqz p5, :cond_1

    add-int/2addr v5, p2

    add-int p5, p7, v5

    goto :goto_1

    :cond_1
    sub-int p5, p7, v5

    :goto_1
    shl-int/lit8 p6, p6, 0x8

    sub-int/2addr p3, p6

    aput p3, p1, v2

    shl-int/lit8 p3, p5, 0x8

    sub-int/2addr p4, p3

    aput p4, p1, v3

    aget p3, p1, v2

    shl-int/lit8 p4, v6, 0x8

    add-int/2addr p3, p4

    aput p3, p1, v4

    aget p3, p1, v3

    shl-int/lit8 p2, p2, 0x8

    add-int/2addr p3, p2

    aput p3, p1, v1

    return-void

    :cond_2
    shl-int/2addr p2, v4

    iget-object v0, p0, La;->g:[B

    add-int/lit8 v5, p2, 0x1

    aget-byte p2, v0, p2

    iget-object v0, p0, La;->g:[B

    add-int/lit8 v6, v5, 0x1

    aget-byte v0, v0, v5

    iget-object v5, p0, La;->g:[B

    add-int/lit8 v7, v6, 0x1

    aget-byte v5, v5, v6

    and-int/lit16 v5, v5, 0xff

    iget-object v6, p0, La;->g:[B

    aget-byte v6, v6, v7

    and-int/lit16 v6, v6, 0xff

    and-int/lit8 v7, p5, 0x1

    if-eqz v7, :cond_3

    add-int/2addr p2, v5

    add-int/2addr p6, p2

    goto :goto_2

    :cond_3
    sub-int/2addr p6, p2

    :goto_2
    and-int/lit8 p2, p5, 0x2

    if-eqz p2, :cond_4

    add-int/2addr v0, v6

    add-int p2, p7, v0

    goto :goto_3

    :cond_4
    sub-int p2, p7, v0

    :goto_3
    shl-int/lit8 p5, p6, 0x8

    sub-int/2addr p3, p5

    aput p3, p1, v2

    shl-int/lit8 p2, p2, 0x8

    sub-int/2addr p4, p2

    aput p4, p1, v3

    aget p2, p1, v2

    shl-int/lit8 p3, v5, 0x8

    add-int/2addr p2, p3

    aput p2, p1, v4

    aget p2, p1, v3

    shl-int/lit8 p3, v6, 0x8

    add-int/2addr p2, p3

    aput p2, p1, v1

    return-void
.end method

.method private a(I)[I
    .locals 11

    sget-object v0, La;->a:[I

    iget v1, p0, La;->a:I

    and-int/lit8 v1, v1, 0x4

    iget v2, p0, La;->e:I

    const/4 v3, 0x0

    const/4 v4, 0x0

    sput v2, La;->h:I

    if-eqz v1, :cond_2

    iget-object v1, p0, La;->a:[[[I

    if-nez v1, :cond_0

    return-object v3

    :cond_0
    iget v1, p0, La;->e:I

    iget-object v2, p0, La;->a:[[[I

    iget-object v5, p0, La;->c:[B

    aget-byte v5, v5, p1

    aget-object v2, v2, v5

    array-length v2, v2

    iget-object v5, p0, La;->a:[[[I

    if-lt v1, v2, :cond_1

    iget-object v1, p0, La;->c:[B

    aget-byte v1, v1, p1

    aget-object v1, v5, v1

    aget-object v1, v1, v4

    goto :goto_0

    :cond_1
    iget-object v1, p0, La;->c:[B

    aget-byte v1, v1, p1

    aget-object v1, v5, v1

    iget v2, p0, La;->e:I

    aget-object v1, v1, v2

    goto :goto_0

    :cond_2
    iget-object v1, p0, La;->a:[[[I

    aget-object v1, v1, v4

    iget v2, p0, La;->e:I

    aget-object v1, v1, v2

    :goto_0
    if-nez v1, :cond_3

    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v0, "DecodeImage() FAILED !"

    :goto_1
    invoke-virtual {p1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-object v3

    :cond_3
    iget-object v2, p0, La;->d:[B

    aget-byte v2, v2, p1

    and-int/lit16 v2, v2, 0xff

    sput v2, La;->f:I

    iget-object v2, p0, La;->e:[B

    aget-byte v2, v2, p1

    and-int/lit16 v2, v2, 0xff

    sput v2, La;->g:I

    sget v2, La;->f:I

    sget v5, La;->g:I

    mul-int v2, v2, v5

    sget-object v5, La;->a:[I

    array-length v5, v5

    if-le v2, v5, :cond_4

    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "ERROR: sizeX x sizeY > temp.length ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    sget v1, La;->f:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, " x "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    sget v1, La;->g:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, " = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    sget v1, La;->f:I

    sget v2, La;->g:I

    mul-int v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, " > "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    sget-object v1, La;->a:[I

    array-length v1, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, ") !!!"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_4
    iget-object v2, p0, La;->o:[B

    iget-object v3, p0, La;->d:[I

    aget v3, v3, p1

    sget v5, La;->f:I

    sget v6, La;->g:I

    mul-int v5, v5, v6

    iget-short v6, p0, La;->a:S

    const/16 v7, 0x64f0

    if-ne v6, v7, :cond_7

    const/4 v6, 0x0

    :goto_2
    if-ge v6, v5, :cond_12

    add-int/lit8 v7, v3, 0x1

    aget-byte v3, v2, v3

    and-int/lit16 v3, v3, 0xff

    iget v8, p0, La;->a:I

    and-int/lit8 v8, v8, 0x4

    iget-object v9, p0, La;->b:[I

    if-eqz v8, :cond_5

    iget-object v8, p0, La;->c:[B

    aget-byte v8, v8, p1

    aget v8, v9, v8

    and-int/2addr v8, v3

    aget v8, v1, v8

    iget-object v9, p0, La;->c:[I

    iget-object v10, p0, La;->c:[B

    aget-byte v10, v10, p1

    aget v9, v9, v10

    goto :goto_3

    :cond_5
    aget v8, v9, v4

    and-int/2addr v8, v3

    aget v8, v1, v8

    iget-object v9, p0, La;->c:[I

    aget v9, v9, v4

    :goto_3
    shr-int/2addr v3, v9

    :goto_4
    add-int/lit8 v9, v3, -0x1

    if-ltz v3, :cond_6

    add-int/lit8 v3, v6, 0x1

    aput v8, v0, v6

    move v6, v3

    move v3, v9

    goto :goto_4

    :cond_6
    move v3, v7

    goto :goto_2

    :cond_7
    iget-short p1, p0, La;->a:S

    const/16 v6, 0x27f1

    const/16 v7, 0x7f

    if-ne p1, v6, :cond_a

    :goto_5
    if-ge v4, v5, :cond_12

    add-int/lit8 p1, v3, 0x1

    aget-byte v3, v2, v3

    and-int/lit16 v3, v3, 0xff

    if-le v3, v7, :cond_9

    add-int/lit8 v6, p1, 0x1

    aget-byte p1, v2, p1

    and-int/lit16 p1, p1, 0xff

    aget p1, v1, p1

    add-int/lit8 v3, v3, -0x80

    :goto_6
    add-int/lit8 v8, v3, -0x1

    if-lez v3, :cond_8

    add-int/lit8 v3, v4, 0x1

    aput p1, v0, v4

    move v4, v3

    move v3, v8

    goto :goto_6

    :cond_8
    move v3, v6

    goto :goto_5

    :cond_9
    add-int/lit8 v6, v4, 0x1

    aget v3, v1, v3

    aput v3, v0, v4

    move v3, p1

    move v4, v6

    goto :goto_5

    :cond_a
    iget-short p1, p0, La;->a:S

    const/16 v6, 0x56f2

    if-ne p1, v6, :cond_e

    :goto_7
    if-ge v4, v5, :cond_12

    add-int/lit8 p1, v3, 0x1

    aget-byte v3, v2, v3

    and-int/lit16 v3, v3, 0xff

    if-le v3, v7, :cond_c

    add-int/lit8 v3, v3, -0x80

    :goto_8
    add-int/lit8 v6, v3, -0x1

    if-lez v3, :cond_b

    add-int/lit8 v3, v4, 0x1

    add-int/lit8 v8, p1, 0x1

    aget-byte p1, v2, p1

    and-int/lit16 p1, p1, 0xff

    aget p1, v1, p1

    aput p1, v0, v4

    move v4, v3

    move v3, v6

    move p1, v8

    goto :goto_8

    :cond_b
    move v3, p1

    goto :goto_7

    :cond_c
    add-int/lit8 v6, p1, 0x1

    aget-byte p1, v2, p1

    and-int/lit16 p1, p1, 0xff

    aget p1, v1, p1

    :goto_9
    add-int/lit8 v8, v3, -0x1

    if-lez v3, :cond_d

    add-int/lit8 v3, v4, 0x1

    aput p1, v0, v4

    move v4, v3

    move v3, v8

    goto :goto_9

    :cond_d
    move v3, v6

    goto :goto_7

    :cond_e
    iget-short p1, p0, La;->a:S

    const/16 v6, 0x1600

    if-ne p1, v6, :cond_f

    :goto_a
    if-ge v4, v5, :cond_12

    add-int/lit8 p1, v4, 0x1

    aget-byte v6, v2, v3

    shr-int/lit8 v6, v6, 0x4

    and-int/lit8 v6, v6, 0xf

    aget v6, v1, v6

    aput v6, v0, v4

    add-int/lit8 v4, p1, 0x1

    aget-byte v6, v2, v3

    and-int/lit8 v6, v6, 0xf

    aget v6, v1, v6

    aput v6, v0, p1

    add-int/lit8 v3, v3, 0x1

    goto :goto_a

    :cond_f
    iget-short p1, p0, La;->a:S

    const/16 v6, 0x400

    if-ne p1, v6, :cond_10

    :goto_b
    if-ge v4, v5, :cond_12

    add-int/lit8 p1, v4, 0x1

    aget-byte v6, v2, v3

    shr-int/lit8 v6, v6, 0x6

    and-int/lit8 v6, v6, 0x3

    aget v6, v1, v6

    aput v6, v0, v4

    add-int/lit8 v4, p1, 0x1

    aget-byte v6, v2, v3

    shr-int/lit8 v6, v6, 0x4

    and-int/lit8 v6, v6, 0x3

    aget v6, v1, v6

    aput v6, v0, p1

    add-int/lit8 p1, v4, 0x1

    aget-byte v6, v2, v3

    shr-int/lit8 v6, v6, 0x2

    and-int/lit8 v6, v6, 0x3

    aget v6, v1, v6

    aput v6, v0, v4

    add-int/lit8 v4, p1, 0x1

    aget-byte v6, v2, v3

    and-int/lit8 v6, v6, 0x3

    aget v6, v1, v6

    aput v6, v0, p1

    add-int/lit8 v3, v3, 0x1

    goto :goto_b

    :cond_10
    iget-short p1, p0, La;->a:S

    const/16 v6, 0x200

    if-ne p1, v6, :cond_11

    :goto_c
    if-ge v4, v5, :cond_12

    add-int/lit8 p1, v4, 0x1

    aget-byte v6, v2, v3

    shr-int/lit8 v6, v6, 0x7

    and-int/lit8 v6, v6, 0x1

    aget v6, v1, v6

    aput v6, v0, v4

    add-int/lit8 v4, p1, 0x1

    aget-byte v6, v2, v3

    shr-int/lit8 v6, v6, 0x6

    and-int/lit8 v6, v6, 0x1

    aget v6, v1, v6

    aput v6, v0, p1

    add-int/lit8 p1, v4, 0x1

    aget-byte v6, v2, v3

    shr-int/lit8 v6, v6, 0x5

    and-int/lit8 v6, v6, 0x1

    aget v6, v1, v6

    aput v6, v0, v4

    add-int/lit8 v4, p1, 0x1

    aget-byte v6, v2, v3

    shr-int/lit8 v6, v6, 0x4

    and-int/lit8 v6, v6, 0x1

    aget v6, v1, v6

    aput v6, v0, p1

    add-int/lit8 p1, v4, 0x1

    aget-byte v6, v2, v3

    shr-int/lit8 v6, v6, 0x3

    and-int/lit8 v6, v6, 0x1

    aget v6, v1, v6

    aput v6, v0, v4

    add-int/lit8 v4, p1, 0x1

    aget-byte v6, v2, v3

    shr-int/lit8 v6, v6, 0x2

    and-int/lit8 v6, v6, 0x1

    aget v6, v1, v6

    aput v6, v0, p1

    add-int/lit8 p1, v4, 0x1

    aget-byte v6, v2, v3

    shr-int/lit8 v6, v6, 0x1

    and-int/lit8 v6, v6, 0x1

    aget v6, v1, v6

    aput v6, v0, v4

    add-int/lit8 v4, p1, 0x1

    aget-byte v6, v2, v3

    and-int/lit8 v6, v6, 0x1

    aget v6, v1, v6

    aput v6, v0, p1

    add-int/lit8 v3, v3, 0x1

    goto :goto_c

    :cond_11
    iget-short p1, p0, La;->a:S

    const/16 v6, 0x5602

    if-ne p1, v6, :cond_12

    :goto_d
    if-ge v4, v5, :cond_12

    add-int/lit8 p1, v4, 0x1

    add-int/lit8 v6, v3, 0x1

    aget-byte v3, v2, v3

    and-int/lit16 v3, v3, 0xff

    aget v3, v1, v3

    aput v3, v0, v4

    move v4, p1

    move v3, v6

    goto :goto_d

    :cond_12
    return-object v0
.end method

.method public static b(I)V
    .locals 3

    sget-object v0, La;->a:[[S

    const/4 v1, 0x0

    aput-object v1, v0, p0

    sget-object v0, La;->f:[I

    const/4 v2, 0x0

    aput v2, v0, p0

    sget-object v0, La;->g:[I

    aput v2, v0, p0

    sget-object v0, La;->b:[[Ljavax/microedition/lcdui/Image;

    aput-object v1, v0, p0

    sget-object v0, La;->e:[I

    aput v2, v0, p0

    return-void
.end method

.method private c(I)I
    .locals 1

    iget-object v0, p0, La;->g:[B

    shl-int/lit8 p1, p1, 0x2

    add-int/lit8 p1, p1, 0x3

    aget-byte p1, v0, p1

    and-int/lit16 p1, p1, 0xff

    return p1
.end method


# virtual methods
.method final a(I)I
    .locals 1

    iget-object v0, p0, La;->m:[B

    aget-byte p1, v0, p1

    and-int/lit16 p1, p1, 0xff

    return p1
.end method

.method final a(II)I
    .locals 2

    iget v0, p0, La;->a:I

    const/high16 v1, 0x40000

    or-int/2addr v0, v1

    iget-object v1, p0, La;->n:[B

    if-nez v0, :cond_0

    iget-object v0, p0, La;->f:[S

    aget-short p1, v0, p1

    add-int/2addr p1, p2

    mul-int/lit8 p1, p1, 0x5

    add-int/lit8 p1, p1, 0x1

    aget-byte p1, v1, p1

    :goto_0
    and-int/lit16 p1, p1, 0xff

    return p1

    :cond_0
    iget-object v0, p0, La;->f:[S

    aget-short p1, v0, p1

    add-int/2addr p1, p2

    mul-int/lit8 p1, p1, 0x7

    add-int/lit8 p1, p1, 0x1

    aget-byte p1, v1, p1

    goto :goto_0
.end method

.method final a(Ljava/lang/String;I)I
    .locals 8

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v2, 0x1e0

    const/4 v3, 0x0

    const/4 v5, 0x4

    move-object v0, p0

    move-object v1, p1

    move v4, p2

    invoke-virtual/range {v0 .. v7}, La;->a(Ljava/lang/String;IIIIZI)I

    move-result p1

    shr-int/lit8 p1, p1, 0x10

    return p1
.end method

.method public final a(Ljava/lang/String;IIIIZI)I
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v6, p1

    move/from16 v7, p4

    move/from16 v8, p5

    move/from16 v1, p7

    invoke-virtual {v0, v1}, La;->a(I)V

    if-nez v6, :cond_0

    return p3

    :cond_0
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v9

    const/4 v10, 0x0

    if-eqz p6, :cond_1

    sget v1, Lg;->af:I

    sget v2, Lg;->af:I

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    invoke-direct {v0, v10}, La;->c(I)I

    move-result v3

    sput v3, Lg;->ae:I

    add-int/lit8 v11, v3, 0x2

    move/from16 v4, p3

    const/4 v12, 0x0

    const/4 v13, 0x0

    :goto_1
    if-ge v2, v9, :cond_22

    add-int/lit8 v3, v1, 0x1

    const/4 v5, 0x0

    const/4 v14, 0x0

    :goto_2
    const/16 p3, 0x82

    const-string v15, "\u010c\u010e\u010d\u010f\u011a\u0147\u011b\u0148\u0158\u0160\u0164\u0159\u0161\u0165\u016e\u017d\u016f\u017e"

    move/from16 v16, v5

    const-string v5, "\u011e\u015e\u0130\u0104\u0118\u015a\u0106\u0179\u017b\u0141\u0143\u011f\u015f\u0131\u0105\u0119\u015b\u0107\u017a\u017c\u0142\u0144"

    if-ge v1, v9, :cond_10

    const/16 v17, 0x1

    invoke-virtual {v6, v1}, Ljava/lang/String;->charAt(I)C

    move-result v10

    move/from16 v18, v2

    const/16 v2, 0x5e

    if-ne v10, v2, :cond_2

    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_9

    :cond_2
    const/16 v2, 0x7c

    if-ne v10, v2, :cond_3

    add-int/lit8 v1, v1, 0x2

    :goto_3
    move/from16 v5, v16

    :goto_4
    move/from16 v2, v18

    const/4 v10, 0x0

    goto :goto_2

    :cond_3
    const/16 v2, 0x24

    if-ne v10, v2, :cond_4

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_4
    const/16 v2, 0x410

    if-lt v10, v2, :cond_6

    const/16 v2, 0x44f

    if-gt v10, v2, :cond_6

    const/16 v2, 0x430

    if-lt v10, v2, :cond_5

    add-int/lit16 v10, v10, 0x100

    goto :goto_5

    :cond_5
    add-int/lit16 v10, v10, 0x100

    const/16 v2, 0x410

    :goto_5
    sub-int/2addr v10, v2

    goto :goto_7

    :cond_6
    const/16 v2, 0xff

    if-le v10, v2, :cond_8

    invoke-virtual {v5, v10}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-gez v2, :cond_7

    invoke-virtual {v15, v10}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-ltz v2, :cond_7

    add-int/lit16 v2, v2, 0x127

    :cond_7
    if-gez v2, :cond_a

    goto :goto_6

    :cond_8
    if-le v10, v2, :cond_9

    :goto_6
    const/4 v10, 0x0

    goto :goto_7

    :cond_9
    and-int/lit16 v10, v10, 0xff

    :goto_7
    move v2, v10

    :cond_a
    invoke-virtual {v0, v2}, La;->b(I)I

    move-result v10

    add-int v10, v16, v10

    if-le v10, v7, :cond_d

    if-lez v1, :cond_b

    add-int/lit8 v1, v1, 0x1

    :cond_b
    if-lez v14, :cond_c

    add-int/lit8 v3, v3, 0x1

    move v10, v3

    goto :goto_a

    :cond_c
    move v14, v10

    move v10, v1

    goto :goto_a

    :cond_d
    move/from16 v19, v3

    const/16 v3, 0x20

    if-ne v2, v3, :cond_e

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    if-ge v1, v3, :cond_e

    add-int/lit8 v3, v1, 0x1

    invoke-virtual {v6, v3}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/16 v15, 0x21

    if-eq v5, v15, :cond_e

    invoke-virtual {v6, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v5, 0x3f

    if-eq v3, v5, :cond_e

    iget-object v2, v0, La;->g:[B

    aget-byte v2, v2, p3

    const/16 v3, 0xff

    and-int/2addr v2, v3

    sub-int v2, v10, v2

    move v3, v1

    move v14, v2

    goto :goto_8

    :cond_e
    const/16 v3, 0x2e

    if-ne v2, v3, :cond_f

    move v3, v1

    move v14, v10

    goto :goto_8

    :cond_f
    move/from16 v3, v19

    :goto_8
    add-int/lit8 v1, v1, 0x1

    move v5, v10

    goto/16 :goto_4

    :cond_10
    move/from16 v18, v2

    const/16 v17, 0x1

    :goto_9
    move v10, v1

    move/from16 v14, v16

    :goto_a
    neg-int v1, v11

    if-lt v4, v1, :cond_1e

    add-int/lit16 v1, v11, 0x190

    if-gt v4, v1, :cond_1e

    const/16 v1, 0x8

    if-ne v8, v1, :cond_11

    sub-int v1, v7, v14

    :goto_b
    add-int v1, p2, v1

    goto :goto_c

    :cond_11
    const/4 v1, 0x1

    if-ne v8, v1, :cond_12

    sub-int v1, v7, v14

    div-int/lit8 v1, v1, 0x2

    goto :goto_b

    :cond_12
    move/from16 v1, p2

    :goto_c
    move v3, v1

    move/from16 v1, v18

    :goto_d
    if-ge v1, v10, :cond_1e

    invoke-virtual {v6, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v7, 0x5e

    if-eq v2, v7, :cond_1e

    const/16 v7, 0x7c

    if-ne v2, v7, :cond_13

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v6, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    add-int/lit8 v2, v2, -0x30

    invoke-virtual {v0, v2}, La;->a(I)V

    :goto_e
    move-object/from16 v16, v5

    const/16 v7, 0xff

    goto/16 :goto_14

    :cond_13
    const/16 v7, 0x24

    if-eq v2, v7, :cond_1c

    const/16 v7, 0x20

    if-ne v2, v7, :cond_14

    iget-object v2, v0, La;->g:[B

    aget-byte v2, v2, p3

    const/16 v7, 0xff

    and-int/2addr v2, v7

    add-int/2addr v3, v2

    goto :goto_e

    :cond_14
    const/16 v7, 0x410

    if-lt v2, v7, :cond_16

    const/16 v7, 0x44f

    if-gt v2, v7, :cond_16

    const/16 v7, 0x430

    if-lt v2, v7, :cond_15

    add-int/lit16 v2, v2, 0x100

    goto :goto_f

    :cond_15
    add-int/lit16 v2, v2, 0x100

    const/16 v7, 0x410

    :goto_f
    sub-int/2addr v2, v7

    goto :goto_10

    :cond_16
    const/16 v7, 0xff

    if-le v2, v7, :cond_19

    invoke-virtual {v5, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    if-gez v7, :cond_17

    invoke-virtual {v15, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    if-ltz v7, :cond_17

    add-int/lit16 v7, v7, 0x127

    :cond_17
    if-gez v7, :cond_18

    const/4 v2, 0x0

    goto :goto_10

    :cond_18
    move v2, v7

    :goto_10
    const/16 v7, 0xff

    goto :goto_11

    :cond_19
    if-le v2, v7, :cond_1a

    const/4 v2, 0x0

    goto :goto_11

    :cond_1a
    and-int/lit16 v2, v2, 0xff

    :goto_11
    if-ltz v4, :cond_1d

    move/from16 v18, v1

    if-ltz v3, :cond_1b

    sget-object v1, Lg;->a:Ljavax/microedition/lcdui/Graphics;

    move-object/from16 v16, v5

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v5}, La;->a(Ljavax/microedition/lcdui/Graphics;IIII)V

    goto :goto_12

    :cond_1b
    move-object/from16 v16, v5

    :goto_12
    invoke-virtual {v0, v2}, La;->b(I)I

    move-result v1

    add-int/2addr v3, v1

    goto :goto_13

    :cond_1c
    const/16 v7, 0xff

    :cond_1d
    move/from16 v18, v1

    move-object/from16 v16, v5

    :goto_13
    move/from16 v1, v18

    :goto_14
    const/16 v17, 0x1

    add-int/lit8 v1, v1, 0x1

    move/from16 v7, p4

    move-object/from16 v5, v16

    goto/16 :goto_d

    :cond_1e
    add-int/2addr v4, v11

    if-ge v12, v14, :cond_1f

    move v12, v14

    :cond_1f
    if-eqz p6, :cond_21

    add-int/lit8 v13, v13, 0x1

    if-lt v10, v9, :cond_20

    sput v10, Lg;->ag:I

    const/16 v17, 0x1

    sput-boolean v17, Lg;->h:Z

    :cond_20
    const/4 v1, 0x4

    if-ne v13, v1, :cond_21

    sput v10, Lg;->ag:I

    return v4

    :cond_21
    move/from16 v7, p4

    move v1, v10

    move v2, v1

    const/4 v10, 0x0

    goto/16 :goto_1

    :cond_22
    shl-int/lit8 v1, v4, 0x10

    add-int v2, p2, v12

    or-int/2addr v1, v2

    return v1
.end method

.method final a()V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, La;->d:[I

    iput-object v0, p0, La;->o:[B

    return-void
.end method

.method final a(I)V
    .locals 0

    if-ltz p1, :cond_0

    iput p1, p0, La;->e:I

    :cond_0
    return-void
.end method

.method final a(IIIIZ)V
    .locals 5

    iget p2, p0, La;->a:I

    const/high16 p3, 0x20000000

    and-int/2addr p2, p3

    if-eqz p2, :cond_0

    return-void

    :cond_0
    iget p2, p0, La;->b:I

    if-nez p2, :cond_1

    return-void

    :cond_1
    iget p2, p0, La;->b:I

    const/4 p3, 0x1

    sub-int/2addr p2, p3

    iget-object p4, p0, La;->a:[[Ljavax/microedition/lcdui/Image;

    if-nez p4, :cond_3

    iget p4, p0, La;->d:I

    if-lez p4, :cond_2

    iget p4, p0, La;->d:I

    goto :goto_0

    :cond_2
    const/4 p4, 0x1

    :goto_0
    new-array p4, p4, [[Ljavax/microedition/lcdui/Image;

    iput-object p4, p0, La;->a:[[Ljavax/microedition/lcdui/Image;

    :cond_3
    iget-object p4, p0, La;->a:[[Ljavax/microedition/lcdui/Image;

    aget-object p4, p4, p1

    if-nez p4, :cond_4

    iget-object p4, p0, La;->a:[[Ljavax/microedition/lcdui/Image;

    iget v0, p0, La;->b:I

    new-array v0, v0, [Ljavax/microedition/lcdui/Image;

    aput-object v0, p4, p1

    :cond_4
    iget p4, p0, La;->e:I

    iput p1, p0, La;->e:I

    const/4 v0, 0x0

    :goto_1
    if-gt v0, p2, :cond_6

    iget-object v1, p0, La;->d:[B

    aget-byte v1, v1, v0

    and-int/lit16 v1, v1, 0xff

    iget-object v2, p0, La;->e:[B

    aget-byte v2, v2, v0

    and-int/lit16 v2, v2, 0xff

    if-lez v1, :cond_5

    if-lez v2, :cond_5

    invoke-direct {p0, v0}, La;->a(I)[I

    move-result-object v3

    if-eqz v3, :cond_5

    iget-object v4, p0, La;->a:[[Ljavax/microedition/lcdui/Image;

    aget-object v4, v4, p1

    invoke-static {v3, v1, v2, p3}, Ljavax/microedition/lcdui/Image;->createRGBImage([IIIZ)Ljavax/microedition/lcdui/Image;

    move-result-object v1

    aput-object v1, v4, v0

    :cond_5
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_6
    iput p4, p0, La;->e:I

    if-eqz p5, :cond_7

    invoke-virtual {p0}, La;->a()V

    :cond_7
    return-void
.end method

.method final a(Ljava/io/DataInputStream;)V
    .locals 2

    :try_start_0
    invoke-virtual {p0, p1}, La;->b(Ljava/io/DataInputStream;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "Asprite Load"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method final a(Ljava/lang/String;)V
    .locals 10

    const/4 v0, 0x0

    sput v0, La;->c:I

    iget-object v1, p0, La;->e:[B

    aget-byte v1, v1, v0

    const/16 v2, 0xff

    and-int/2addr v1, v2

    sput v1, La;->m:I

    sget v1, La;->k:I

    if-ltz v1, :cond_0

    sget v1, La;->k:I

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    sget v3, La;->l:I

    if-gtz v3, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    goto :goto_1

    :cond_1
    sget v3, La;->l:I

    :goto_1
    const/4 v4, 0x0

    :goto_2
    if-ge v1, v3, :cond_f

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/16 v6, 0x20

    const/4 v7, 0x1

    if-ne v5, v6, :cond_2

    iget-object v5, p0, La;->g:[B

    const/16 v6, 0x82

    aget-byte v5, v5, v6

    :goto_3
    and-int/2addr v5, v2

    add-int/2addr v4, v5

    goto/16 :goto_7

    :cond_2
    const/16 v8, 0xa

    if-eq v5, v8, :cond_c

    const/16 v8, 0x5e

    if-ne v5, v8, :cond_3

    goto :goto_6

    :cond_3
    const/4 v8, 0x2

    if-ge v5, v6, :cond_5

    if-ne v5, v7, :cond_4

    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    :cond_4
    if-ne v5, v8, :cond_e

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v5

    goto :goto_5

    :cond_5
    const/16 v6, 0x410

    if-lt v5, v6, :cond_7

    const/16 v9, 0x44f

    if-gt v5, v9, :cond_7

    const/16 v9, 0x430

    if-lt v5, v9, :cond_6

    add-int/lit16 v5, v5, 0x100

    sub-int/2addr v5, v9

    goto :goto_5

    :cond_6
    add-int/lit16 v5, v5, 0x100

    sub-int/2addr v5, v6

    goto :goto_5

    :cond_7
    if-le v5, v2, :cond_9

    const-string v6, "\u011e\u015e\u0130\u0104\u0118\u015a\u0106\u0179\u017b\u0141\u0143\u011f\u015f\u0131\u0105\u0119\u015b\u0107\u017a\u017c\u0142\u0144"

    invoke-virtual {v6, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    if-gez v6, :cond_8

    const-string v6, "\u010c\u010e\u010d\u010f\u011a\u0147\u011b\u0148\u0158\u0160\u0164\u0159\u0161\u0165\u016e\u017d\u016f\u017e"

    invoke-virtual {v6, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    if-ltz v6, :cond_8

    add-int/lit16 v6, v6, 0x127

    :cond_8
    if-gez v6, :cond_b

    goto :goto_4

    :cond_9
    if-le v5, v2, :cond_a

    :goto_4
    const/4 v5, 0x0

    goto :goto_5

    :cond_a
    and-int/lit16 v5, v5, 0xff

    :goto_5
    move v6, v5

    :cond_b
    iget-object v5, p0, La;->g:[B

    shl-int/2addr v6, v8

    add-int/2addr v6, v8

    aget-byte v5, v5, v6

    goto :goto_3

    :cond_c
    :goto_6
    sget v5, La;->c:I

    if-le v4, v5, :cond_d

    sput v4, La;->c:I

    :cond_d
    sget v4, La;->m:I

    iget-object v5, p0, La;->g:[B

    const/16 v6, 0x83

    aget-byte v5, v5, v6

    and-int/2addr v5, v2

    add-int/2addr v5, v0

    add-int/2addr v4, v5

    sput v4, La;->m:I

    const/4 v4, 0x0

    :cond_e
    :goto_7
    add-int/2addr v1, v7

    goto :goto_2

    :cond_f
    sget p1, La;->c:I

    if-le v4, p1, :cond_10

    sput v4, La;->c:I

    :cond_10
    return-void
.end method

.method final a(Ljavax/microedition/lcdui/Graphics;IIII)V
    .locals 10

    iget-object v1, p0, La;->f:[B

    array-length v1, v1

    if-le p2, v1, :cond_0

    return-void

    :cond_0
    iget-object v1, p0, La;->f:[B

    aget-byte v1, v1, p2

    and-int/lit16 v6, v1, 0xff

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_0
    if-ge v8, v6, :cond_c

    iget-object v1, p0, La;->a:[S

    aget-short v1, v1, p2

    add-int/2addr v1, v8

    iget v2, p0, La;->a:I

    and-int/lit16 v2, v2, 0x400

    if-nez v2, :cond_3

    and-int/lit8 v2, p5, 0x1

    iget-object v3, p0, La;->i:[B

    if-eqz v2, :cond_1

    aget-byte v2, v3, v1

    sub-int v2, p3, v2

    goto :goto_1

    :cond_1
    aget-byte v2, v3, v1

    add-int/2addr v2, p3

    :goto_1
    and-int/lit8 v3, p5, 0x2

    iget-object v4, p0, La;->j:[B

    if-eqz v3, :cond_2

    aget-byte v3, v4, v1

    goto :goto_3

    :cond_2
    aget-byte v3, v4, v1

    goto :goto_4

    :cond_3
    and-int/lit8 v2, p5, 0x1

    iget-object v3, p0, La;->d:[S

    if-eqz v2, :cond_4

    aget-short v2, v3, v1

    sub-int v2, p3, v2

    goto :goto_2

    :cond_4
    aget-short v2, v3, v1

    add-int/2addr v2, p3

    :goto_2
    and-int/lit8 v3, p5, 0x2

    iget-object v4, p0, La;->e:[S

    if-eqz v3, :cond_5

    aget-short v3, v4, v1

    :goto_3
    sub-int v3, p4, v3

    goto :goto_5

    :cond_5
    aget-short v3, v4, v1

    :goto_4
    add-int/2addr v3, p4

    :goto_5
    move v4, v3

    move v3, v2

    iget-object v2, p0, La;->c:[S

    aget-short v2, v2, v1

    iget-object v5, p0, La;->k:[B

    aget-byte v5, v5, v1

    and-int/lit16 v5, v5, 0xff

    and-int/lit16 v9, v5, 0xc0

    shl-int/lit8 v9, v9, 0x2

    or-int/2addr v2, v9

    iget v9, p0, La;->a:I

    and-int/lit16 v9, v9, 0x4000

    if-eqz v9, :cond_7

    and-int/lit8 v9, p5, 0x10

    if-nez v9, :cond_7

    iget-object v9, p0, La;->l:[B

    if-eqz v9, :cond_6

    iget-object v9, p0, La;->l:[B

    aget-byte v1, v9, v1

    and-int/lit16 v1, v1, 0xff

    goto :goto_6

    :cond_6
    const/4 v1, 0x0

    :goto_6
    invoke-virtual {p0, v1}, La;->a(I)V

    :cond_7
    and-int/lit8 v1, v5, 0x10

    if-eqz v1, :cond_8

    and-int/lit8 v1, v5, 0xf

    xor-int/2addr v1, p5

    and-int/lit16 v5, v5, 0xf0

    or-int/2addr v5, v1

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, La;->a(Ljavax/microedition/lcdui/Graphics;IIII)V

    goto :goto_7

    :cond_8
    iget-object v1, p0, La;->d:[B

    array-length v1, v1

    if-le v2, v1, :cond_9

    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v2, "Error, module index out of bounds"

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_7

    :cond_9
    and-int/lit8 v1, p5, 0x1

    if-eqz v1, :cond_a

    iget-object v1, p0, La;->d:[B

    aget-byte v1, v1, v2

    and-int/lit16 v1, v1, 0xff

    sub-int/2addr v3, v1

    :cond_a
    and-int/lit8 v1, p5, 0x2

    if-eqz v1, :cond_b

    iget-object v1, p0, La;->e:[B

    aget-byte v1, v1, v2

    and-int/lit16 v1, v1, 0xff

    sub-int/2addr v4, v1

    :cond_b
    and-int/lit8 v1, v5, 0xf

    xor-int/2addr v1, p5

    and-int/lit16 v5, v5, 0xf0

    or-int/2addr v5, v1

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, La;->b(Ljavax/microedition/lcdui/Graphics;IIII)V

    :goto_7
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_0

    :cond_c
    return-void
.end method

.method final a(Ljavax/microedition/lcdui/Graphics;IIIIIII)V
    .locals 6

    iget p7, p0, La;->a:I

    const/high16 p8, 0x40000

    or-int/2addr p7, p8

    iget-object v0, p0, La;->f:[S

    if-nez p7, :cond_0

    aget-short p2, v0, p2

    add-int/2addr p2, p3

    mul-int/lit8 p2, p2, 0x5

    goto :goto_0

    :cond_0
    aget-short p2, v0, p2

    add-int/2addr p2, p3

    mul-int/lit8 p2, p2, 0x7

    :goto_0
    iget-object p3, p0, La;->n:[B

    aget-byte p3, p3, p2

    and-int/lit16 p3, p3, 0xff

    iget-object p7, p0, La;->n:[B

    add-int/lit8 v0, p2, 0x6

    aget-byte p7, p7, v0

    and-int/lit16 p7, p7, 0xc0

    shl-int/lit8 p7, p7, 0x2

    or-int v2, p3, p7

    iget p3, p0, La;->a:I

    or-int/2addr p3, p8

    if-nez p3, :cond_3

    and-int/lit8 p3, p6, 0x1

    iget-object p7, p0, La;->n:[B

    if-eqz p3, :cond_1

    add-int/lit8 p3, p2, 0x2

    aget-byte p3, p7, p3

    add-int/lit8 p3, p3, 0x0

    goto :goto_1

    :cond_1
    add-int/lit8 p3, p2, 0x2

    aget-byte p3, p7, p3

    rsub-int/lit8 p3, p3, 0x0

    :goto_1
    and-int/lit8 p7, p6, 0x2

    iget-object v0, p0, La;->n:[B

    if-eqz p7, :cond_2

    add-int/lit8 p7, p2, 0x3

    aget-byte p7, v0, p7

    goto :goto_3

    :cond_2
    add-int/lit8 p7, p2, 0x3

    aget-byte p7, v0, p7

    goto :goto_4

    :cond_3
    and-int/lit8 p3, p6, 0x1

    iget-object p7, p0, La;->n:[B

    if-eqz p3, :cond_4

    add-int/lit8 p3, p2, 0x2

    aget-byte p3, p7, p3

    and-int/lit16 p3, p3, 0xff

    iget-object p7, p0, La;->n:[B

    add-int/lit8 v0, p2, 0x3

    aget-byte p7, p7, v0

    and-int/lit16 p7, p7, 0xff

    shl-int/lit8 p7, p7, 0x8

    add-int/2addr p3, p7

    int-to-short p3, p3

    add-int/lit8 p3, p3, 0x0

    goto :goto_2

    :cond_4
    add-int/lit8 p3, p2, 0x2

    aget-byte p3, p7, p3

    and-int/lit16 p3, p3, 0xff

    iget-object p7, p0, La;->n:[B

    add-int/lit8 v0, p2, 0x3

    aget-byte p7, p7, v0

    and-int/lit16 p7, p7, 0xff

    shl-int/lit8 p7, p7, 0x8

    add-int/2addr p3, p7

    int-to-short p3, p3

    rsub-int/lit8 p3, p3, 0x0

    :goto_2
    and-int/lit8 p7, p6, 0x2

    iget-object v0, p0, La;->n:[B

    if-eqz p7, :cond_5

    add-int/lit8 p7, p2, 0x4

    aget-byte p7, v0, p7

    and-int/lit16 p7, p7, 0xff

    iget-object v0, p0, La;->n:[B

    add-int/lit8 v1, p2, 0x5

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    add-int/2addr p7, v0

    int-to-short p7, p7

    :goto_3
    add-int/lit8 p7, p7, 0x0

    goto :goto_5

    :cond_5
    add-int/lit8 p7, p2, 0x4

    aget-byte p7, v0, p7

    and-int/lit16 p7, p7, 0xff

    iget-object v0, p0, La;->n:[B

    add-int/lit8 v1, p2, 0x5

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    add-int/2addr p7, v0

    int-to-short p7, p7

    :goto_4
    rsub-int/lit8 p7, p7, 0x0

    :goto_5
    iget v0, p0, La;->a:I

    or-int/2addr p8, v0

    iget-object v0, p0, La;->n:[B

    if-nez p8, :cond_6

    sub-int v3, p4, p3

    sub-int v4, p5, p7

    add-int/lit8 p2, p2, 0x4

    aget-byte p2, v0, p2

    xor-int v5, p6, p2

    move-object v0, p0

    move-object v1, p1

    :goto_6
    invoke-virtual/range {v0 .. v5}, La;->a(Ljavax/microedition/lcdui/Graphics;IIII)V

    return-void

    :cond_6
    move-object v1, p1

    sub-int v3, p4, p3

    sub-int v4, p5, p7

    add-int/lit8 p2, p2, 0x6

    aget-byte p1, v0, p2

    xor-int v5, p6, p1

    move-object v0, p0

    goto :goto_6
.end method

.method final a([IIIIIIII)V
    .locals 8

    iget p4, p0, La;->a:I

    const/high16 p5, 0x40000

    or-int/2addr p4, p5

    iget-object p7, p0, La;->f:[S

    if-nez p4, :cond_0

    aget-short p2, p7, p2

    add-int/2addr p2, p3

    mul-int/lit8 p2, p2, 0x5

    goto :goto_0

    :cond_0
    aget-short p2, p7, p2

    add-int/2addr p2, p3

    mul-int/lit8 p2, p2, 0x7

    :goto_0
    iget-object p3, p0, La;->n:[B

    aget-byte p3, p3, p2

    and-int/lit16 p3, p3, 0xff

    iget-object p4, p0, La;->n:[B

    add-int/lit8 p7, p2, 0x6

    aget-byte p4, p4, p7

    and-int/lit16 p4, p4, 0xc0

    shl-int/lit8 p4, p4, 0x2

    or-int v2, p3, p4

    iget p3, p0, La;->a:I

    or-int/2addr p3, p5

    if-nez p3, :cond_3

    and-int/lit8 p3, p6, 0x1

    iget-object p4, p0, La;->n:[B

    if-eqz p3, :cond_1

    add-int/lit8 p3, p2, 0x2

    aget-byte p3, p4, p3

    add-int/lit8 p3, p3, 0x0

    goto :goto_1

    :cond_1
    add-int/lit8 p3, p2, 0x2

    aget-byte p3, p4, p3

    rsub-int/lit8 p3, p3, 0x0

    :goto_1
    and-int/lit8 p4, p6, 0x2

    iget-object p7, p0, La;->n:[B

    if-eqz p4, :cond_2

    add-int/lit8 p4, p2, 0x3

    aget-byte p4, p7, p4

    goto :goto_3

    :cond_2
    add-int/lit8 p4, p2, 0x3

    aget-byte p4, p7, p4

    goto :goto_4

    :cond_3
    and-int/lit8 p3, p6, 0x1

    iget-object p4, p0, La;->n:[B

    if-eqz p3, :cond_4

    add-int/lit8 p3, p2, 0x2

    aget-byte p3, p4, p3

    and-int/lit16 p3, p3, 0xff

    iget-object p4, p0, La;->n:[B

    add-int/lit8 p7, p2, 0x3

    aget-byte p4, p4, p7

    and-int/lit16 p4, p4, 0xff

    shl-int/lit8 p4, p4, 0x8

    add-int/2addr p3, p4

    int-to-short p3, p3

    add-int/lit8 p3, p3, 0x0

    goto :goto_2

    :cond_4
    add-int/lit8 p3, p2, 0x2

    aget-byte p3, p4, p3

    and-int/lit16 p3, p3, 0xff

    iget-object p4, p0, La;->n:[B

    add-int/lit8 p7, p2, 0x3

    aget-byte p4, p4, p7

    and-int/lit16 p4, p4, 0xff

    shl-int/lit8 p4, p4, 0x8

    add-int/2addr p3, p4

    int-to-short p3, p3

    rsub-int/lit8 p3, p3, 0x0

    :goto_2
    and-int/lit8 p4, p6, 0x2

    iget-object p7, p0, La;->n:[B

    if-eqz p4, :cond_5

    add-int/lit8 p4, p2, 0x4

    aget-byte p4, p7, p4

    and-int/lit16 p4, p4, 0xff

    iget-object p7, p0, La;->n:[B

    add-int/lit8 v0, p2, 0x5

    aget-byte p7, p7, v0

    and-int/lit16 p7, p7, 0xff

    shl-int/lit8 p7, p7, 0x8

    add-int/2addr p4, p7

    int-to-short p4, p4

    :goto_3
    add-int/lit8 p4, p4, 0x0

    goto :goto_5

    :cond_5
    add-int/lit8 p4, p2, 0x4

    aget-byte p4, p7, p4

    and-int/lit16 p4, p4, 0xff

    iget-object p7, p0, La;->n:[B

    add-int/lit8 v0, p2, 0x5

    aget-byte p7, p7, v0

    and-int/lit16 p7, p7, 0xff

    shl-int/lit8 p7, p7, 0x8

    add-int/2addr p4, p7

    int-to-short p4, p4

    :goto_4
    rsub-int/lit8 p4, p4, 0x0

    :goto_5
    move v6, p3

    move v7, p4

    iget p3, p0, La;->a:I

    or-int/2addr p3, p5

    iget-object p4, p0, La;->n:[B

    if-nez p3, :cond_6

    add-int/lit8 p2, p2, 0x4

    aget-byte p2, p4, p2

    :goto_6
    and-int/lit8 p2, p2, 0xf

    xor-int v5, p6, p2

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v7}, La;->a([IIIIIII)V

    return-void

    :cond_6
    add-int/lit8 p2, p2, 0x6

    aget-byte p2, p4, p2

    goto :goto_6
.end method

.method final b(I)I
    .locals 1

    iget-object v0, p0, La;->g:[B

    shl-int/lit8 p1, p1, 0x2

    add-int/lit8 p1, p1, 0x2

    aget-byte p1, v0, p1

    and-int/lit16 p1, p1, 0xff

    return p1
.end method

.method final b(II)I
    .locals 2

    iget v0, p0, La;->a:I

    const/high16 v1, 0x40000

    or-int/2addr v0, v1

    iget-object v1, p0, La;->f:[S

    if-nez v0, :cond_0

    aget-short p1, v1, p1

    add-int/2addr p1, p2

    mul-int/lit8 p1, p1, 0x5

    goto :goto_0

    :cond_0
    aget-short p1, v1, p1

    add-int/2addr p1, p2

    mul-int/lit8 p1, p1, 0x7

    :goto_0
    iget-object p2, p0, La;->n:[B

    aget-byte p2, p2, p1

    and-int/lit16 p2, p2, 0xff

    iget-object v0, p0, La;->n:[B

    add-int/lit8 p1, p1, 0x6

    aget-byte p1, v0, p1

    and-int/lit16 p1, p1, 0xc0

    shl-int/lit8 p1, p1, 0x2

    or-int/2addr p1, p2

    invoke-virtual {p0, p1}, La;->b(I)I

    move-result p1

    return p1
.end method

.method final b()V
    .locals 2

    const/4 v0, 0x0

    iput v0, p0, La;->a:I

    iput v0, p0, La;->b:I

    const/4 v1, 0x0

    iput-object v1, p0, La;->c:[B

    iput-object v1, p0, La;->a:[B

    iput-object v1, p0, La;->b:[B

    iput-object v1, p0, La;->d:[B

    iput-object v1, p0, La;->e:[B

    iput-object v1, p0, La;->c:[S

    iput-object v1, p0, La;->d:[S

    iput-object v1, p0, La;->e:[S

    iput-object v1, p0, La;->i:[B

    iput-object v1, p0, La;->j:[B

    iput-object v1, p0, La;->k:[B

    iput-object v1, p0, La;->l:[B

    iput-object v1, p0, La;->h:[B

    iput-object v1, p0, La;->f:[B

    iput-object v1, p0, La;->a:[S

    iput-object v1, p0, La;->b:[S

    iput-object v1, p0, La;->g:[B

    iput-object v1, p0, La;->n:[B

    iput-object v1, p0, La;->m:[B

    iput-object v1, p0, La;->f:[S

    iput-object v1, p0, La;->a:[[[I

    iput-short v0, p0, La;->a:S

    iput-object v1, p0, La;->d:[I

    iput-object v1, p0, La;->o:[B

    return-void
.end method

.method final b(II)V
    .locals 4

    const/4 p1, 0x0

    const/4 p2, 0x0

    :goto_0
    iget-object v0, p0, La;->a:[[[I

    array-length v0, v0

    if-ge p2, v0, :cond_2

    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, La;->a:[[[I

    aget-object v1, v1, p2

    aget-object v1, v1, p1

    array-length v1, v1

    if-ge v0, v1, :cond_1

    iget-object v1, p0, La;->a:[[[I

    aget-object v1, v1, p2

    aget-object v1, v1, p1

    aget v1, v1, v0

    const v2, 0xffffff

    and-int/2addr v1, v2

    const v3, 0xff00ff

    if-eq v1, v3, :cond_0

    iget-object v1, p0, La;->a:[[[I

    aget-object v1, v1, p2

    aget-object v1, v1, p1

    aget v1, v1, v0

    shr-int/lit8 v1, v1, 0x18

    if-eqz v1, :cond_0

    iget-object v1, p0, La;->a:[[[I

    aget-object v1, v1, p2

    aget-object v1, v1, p1

    iget-object v3, p0, La;->a:[[[I

    aget-object v3, v3, p2

    aget-object v3, v3, p1

    aget v3, v3, v0

    and-int/2addr v2, v3

    const/high16 v3, -0x80000000

    or-int/2addr v2, v3

    aput v2, v1, v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method final b(Ljava/io/DataInputStream;)V
    .locals 18

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    :try_start_0
    invoke-static {v0}, Lg;->a(Ljava/io/DataInputStream;)S

    move-result v2

    const/16 v3, 0x3df

    if-eq v2, v3, :cond_0

    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v3, "ERROR: Invalid BSprite version !"

    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_0
    invoke-static {v0}, Lg;->b(Ljava/io/DataInputStream;)I

    move-result v2

    iput v2, v1, La;->a:I

    invoke-static {v0}, Lg;->a(Ljava/io/DataInputStream;)I

    move-result v2

    iput v2, v1, La;->b:I

    iget v2, v1, La;->b:I

    const/4 v3, 0x2

    const/4 v4, 0x0

    if-lez v2, :cond_5

    iget v2, v1, La;->a:I

    and-int/lit8 v2, v2, 0x4

    if-eqz v2, :cond_1

    iget v2, v1, La;->b:I

    new-array v2, v2, [B

    iput-object v2, v1, La;->c:[B

    :cond_1
    iget v2, v1, La;->a:I

    and-int/2addr v2, v3

    if-eqz v2, :cond_2

    iget v2, v1, La;->b:I

    new-array v2, v2, [B

    iput-object v2, v1, La;->a:[B

    iget v2, v1, La;->b:I

    new-array v2, v2, [B

    iput-object v2, v1, La;->b:[B

    :cond_2
    iget v2, v1, La;->b:I

    new-array v2, v2, [B

    iput-object v2, v1, La;->d:[B

    iget v2, v1, La;->b:I

    new-array v2, v2, [B

    iput-object v2, v1, La;->e:[B

    const/4 v2, 0x0

    const/4 v5, 0x0

    :goto_0
    iget v6, v1, La;->b:I

    if-ge v2, v6, :cond_6

    iget v6, v1, La;->a:I

    and-int/2addr v6, v3

    if-eqz v6, :cond_3

    iget-object v6, v1, La;->a:[B

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readByte()B

    move-result v7

    aput-byte v7, v6, v2

    iget-object v6, v1, La;->b:[B

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readByte()B

    move-result v7

    aput-byte v7, v6, v2

    :cond_3
    iget v6, v1, La;->a:I

    and-int/lit8 v6, v6, 0x4

    if-eqz v6, :cond_4

    iget-object v6, v1, La;->c:[B

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readByte()B

    move-result v7

    aput-byte v7, v6, v2

    iget-object v6, v1, La;->c:[B

    aget-byte v6, v6, v2

    if-le v6, v5, :cond_4

    iget-object v5, v1, La;->c:[B

    aget-byte v5, v5, v2

    :cond_4
    iget-object v6, v1, La;->d:[B

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readByte()B

    move-result v7

    aput-byte v7, v6, v2

    iget-object v6, v1, La;->e:[B

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readByte()B

    move-result v7

    aput-byte v7, v6, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_5
    const/4 v5, 0x0

    :cond_6
    const/4 v2, 0x1

    add-int/2addr v5, v2

    invoke-static {v0}, Lg;->a(Ljava/io/DataInputStream;)I

    move-result v6

    if-lez v6, :cond_c

    new-array v7, v6, [S

    iput-object v7, v1, La;->c:[S

    iget v7, v1, La;->a:I

    and-int/lit16 v7, v7, 0x400

    if-nez v7, :cond_7

    new-array v7, v6, [B

    iput-object v7, v1, La;->i:[B

    new-array v7, v6, [B

    iput-object v7, v1, La;->j:[B

    goto :goto_1

    :cond_7
    new-array v7, v6, [S

    iput-object v7, v1, La;->d:[S

    new-array v7, v6, [S

    iput-object v7, v1, La;->e:[S

    :goto_1
    new-array v7, v6, [B

    iput-object v7, v1, La;->k:[B

    iget v7, v1, La;->a:I

    and-int/lit16 v7, v7, 0x4000

    if-eqz v7, :cond_8

    new-array v7, v6, [B

    iput-object v7, v1, La;->l:[B

    :cond_8
    const/4 v7, 0x0

    :goto_2
    if-ge v7, v6, :cond_c

    iget v8, v1, La;->a:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    and-int/lit16 v8, v8, 0x200

    iget-object v9, v1, La;->c:[S

    if-eqz v8, :cond_9

    :try_start_1
    invoke-static {v0}, Lg;->a(Ljava/io/DataInputStream;)I

    move-result v8

    int-to-short v8, v8

    aput-short v8, v9, v7

    goto :goto_3

    :cond_9
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v8

    int-to-short v8, v8

    aput-short v8, v9, v7

    :goto_3
    iget v8, v1, La;->a:I

    and-int/lit16 v8, v8, 0x400

    if-nez v8, :cond_a

    iget-object v8, v1, La;->i:[B

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readByte()B

    move-result v9

    aput-byte v9, v8, v7

    iget-object v8, v1, La;->j:[B

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readByte()B

    move-result v9

    aput-byte v9, v8, v7

    goto :goto_4

    :cond_a
    iget-object v8, v1, La;->d:[S

    invoke-static {v0}, Lg;->a(Ljava/io/DataInputStream;)S

    move-result v9

    aput-short v9, v8, v7

    iget-object v8, v1, La;->e:[S

    invoke-static {v0}, Lg;->a(Ljava/io/DataInputStream;)S

    move-result v9

    aput-short v9, v8, v7

    :goto_4
    iget v8, v1, La;->a:I

    and-int/lit16 v8, v8, 0x4000

    if-eqz v8, :cond_b

    iget-object v8, v1, La;->l:[B

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readByte()B

    move-result v9

    aput-byte v9, v8, v7

    :cond_b
    iget-object v8, v1, La;->k:[B

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readByte()B

    move-result v9

    aput-byte v9, v8, v7

    iget-object v8, v1, La;->c:[S

    aget-short v9, v8, v7

    iget-object v10, v1, La;->k:[B

    aget-byte v10, v10, v7

    and-int/lit16 v10, v10, 0xc0

    shl-int/2addr v10, v3

    add-int/2addr v9, v10

    int-to-short v9, v9

    aput-short v9, v8, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    :cond_c
    iget v6, v1, La;->a:I

    const v7, 0x8000

    and-int/2addr v6, v7

    if-eqz v6, :cond_d

    invoke-static {v0}, Lg;->a(Ljava/io/DataInputStream;)I

    move-result v6

    shl-int/2addr v6, v3

    new-array v6, v6, [B

    iput-object v6, v1, La;->h:[B

    iget-object v6, v1, La;->h:[B

    invoke-virtual {v0, v6}, Ljava/io/DataInputStream;->read([B)I

    :cond_d
    invoke-static {v0}, Lg;->a(Ljava/io/DataInputStream;)I

    move-result v6

    if-lez v6, :cond_12

    new-array v8, v6, [B

    iput-object v8, v1, La;->f:[B

    new-array v8, v6, [S

    iput-object v8, v1, La;->a:[S

    iget v8, v1, La;->a:I

    and-int/2addr v8, v7

    if-eqz v8, :cond_e

    add-int/lit8 v8, v6, 0x1

    new-array v8, v8, [S

    iput-object v8, v1, La;->b:[S

    :cond_e
    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_5
    if-ge v8, v6, :cond_10

    iget-object v10, v1, La;->f:[B

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readByte()B

    move-result v11

    aput-byte v11, v10, v8

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readByte()B

    iget-object v10, v1, La;->a:[S

    invoke-static {v0}, Lg;->a(Ljava/io/DataInputStream;)S

    move-result v11

    aput-short v11, v10, v8

    iget v10, v1, La;->a:I

    and-int/2addr v10, v7

    if-eqz v10, :cond_f

    iget-object v10, v1, La;->b:[S

    aput-short v9, v10, v8

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readByte()B

    move-result v10

    add-int/2addr v9, v10

    int-to-short v9, v9

    :cond_f
    add-int/lit8 v8, v8, 0x1

    goto :goto_5

    :cond_10
    iget v8, v1, La;->a:I

    and-int/2addr v7, v8

    if-eqz v7, :cond_11

    iget-object v7, v1, La;->b:[S

    iget-object v8, v1, La;->b:[S

    array-length v8, v8

    sub-int/2addr v8, v2

    aput-short v9, v7, v8

    :cond_11
    shl-int/2addr v6, v3

    new-array v6, v6, [B

    iput-object v6, v1, La;->g:[B

    iget-object v6, v1, La;->g:[B

    invoke-virtual {v0, v6}, Ljava/io/DataInputStream;->read([B)I

    :cond_12
    invoke-static {v0}, Lg;->a(Ljava/io/DataInputStream;)I

    move-result v6

    iget v7, v1, La;->a:I

    const/high16 v8, 0x40000

    or-int/2addr v7, v8

    if-nez v7, :cond_13

    mul-int/lit8 v7, v6, 0x5

    new-array v7, v7, [B

    iput-object v7, v1, La;->n:[B

    goto :goto_6

    :cond_13
    mul-int/lit8 v7, v6, 0x7

    new-array v7, v7, [B

    iput-object v7, v1, La;->n:[B

    :goto_6
    if-lez v6, :cond_14

    iget-object v6, v1, La;->n:[B

    invoke-virtual {v0, v6}, Ljava/io/DataInputStream;->read([B)I

    :cond_14
    invoke-static {v0}, Lg;->a(Ljava/io/DataInputStream;)I

    move-result v6

    new-array v7, v6, [B

    iput-object v7, v1, La;->m:[B

    new-array v7, v6, [S

    iput-object v7, v1, La;->f:[S

    if-lez v6, :cond_15

    const/4 v7, 0x0

    :goto_7
    if-ge v7, v6, :cond_15

    iget-object v8, v1, La;->m:[B

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readByte()B

    move-result v9

    aput-byte v9, v8, v7

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readByte()B

    iget-object v8, v1, La;->f:[S

    invoke-static {v0}, Lg;->a(Ljava/io/DataInputStream;)S

    move-result v9

    aput-short v9, v8, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_7

    :cond_15
    iget v6, v1, La;->b:I

    if-gtz v6, :cond_16

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    const-string v3, "WARNING: sprite with num modules = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    iget v3, v1, La;->b:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void

    :cond_16
    iget v6, v1, La;->a:I

    const/high16 v7, 0x20000000

    and-int/2addr v6, v7

    const/16 v7, 0x100

    if-eqz v6, :cond_1f

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v3

    iget-object v5, v1, La;->a:[[Ljavax/microedition/lcdui/Image;

    if-nez v5, :cond_17

    new-array v5, v3, [[Ljavax/microedition/lcdui/Image;

    iput-object v5, v1, La;->a:[[Ljavax/microedition/lcdui/Image;

    :cond_17
    const/4 v5, 0x0

    :goto_8
    if-ge v5, v3, :cond_1e

    invoke-static {v0}, Lg;->a(Ljava/io/DataInputStream;)S

    move-result v6

    const v8, 0xffff

    and-int/2addr v6, v8

    new-array v8, v6, [B

    invoke-virtual {v0, v8}, Ljava/io/DataInputStream;->read([B)I

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v9
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    iget-object v10, v1, La;->a:[[Ljavax/microedition/lcdui/Image;

    if-nez v9, :cond_18

    :try_start_2
    new-array v9, v2, [Ljavax/microedition/lcdui/Image;

    aput-object v9, v10, v5

    iget-object v9, v1, La;->a:[[Ljavax/microedition/lcdui/Image;

    aget-object v9, v9, v5

    invoke-static {v8, v4, v6}, Ljavax/microedition/lcdui/Image;->createImage([BII)Ljavax/microedition/lcdui/Image;

    move-result-object v6

    aput-object v6, v9, v4

    const/4 v9, 0x1

    goto :goto_a

    :cond_18
    aget-object v10, v10, v5

    if-nez v10, :cond_19

    iget-object v10, v1, La;->a:[[Ljavax/microedition/lcdui/Image;

    new-array v11, v9, [Ljavax/microedition/lcdui/Image;

    aput-object v11, v10, v5

    :cond_19
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v10

    if-nez v10, :cond_1a

    const/16 v10, 0x100

    :cond_1a
    const/4 v11, 0x0

    :goto_9
    if-ge v11, v9, :cond_1c

    mul-int/lit8 v12, v10, 0x3

    add-int/lit8 v12, v12, 0x4

    new-array v13, v12, [B

    invoke-virtual {v0, v13}, Ljava/io/DataInputStream;->read([B)I

    const/16 v14, 0x29

    invoke-static {v13, v4, v8, v14, v12}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v13, v10, 0x4

    new-array v14, v13, [B

    invoke-virtual {v0, v14}, Ljava/io/DataInputStream;->read([B)I

    add-int/lit8 v12, v12, 0x31

    invoke-static {v14, v4, v8, v12, v13}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v12, v1, La;->a:[[Ljavax/microedition/lcdui/Image;

    aget-object v12, v12, v5

    aget-object v12, v12, v11

    if-nez v12, :cond_1b

    iget-object v12, v1, La;->a:[[Ljavax/microedition/lcdui/Image;

    aget-object v12, v12, v5

    invoke-static {v8, v4, v6}, Ljavax/microedition/lcdui/Image;->createImage([BII)Ljavax/microedition/lcdui/Image;

    move-result-object v13

    aput-object v13, v12, v11

    :cond_1b
    add-int/lit8 v11, v11, 0x1

    goto :goto_9

    :cond_1c
    :goto_a
    iget v6, v1, La;->d:I

    if-le v9, v6, :cond_1d

    iput v9, v1, La;->d:I

    :cond_1d
    add-int/lit8 v5, v5, 0x1

    goto :goto_8

    :cond_1e
    return-void

    :cond_1f
    iget v6, v1, La;->a:I

    const/high16 v8, 0x1000000

    and-int/2addr v6, v8

    if-nez v6, :cond_20

    return-void

    :cond_20
    invoke-static {v0}, Lg;->a(Ljava/io/DataInputStream;)S

    move-result v6

    const/4 v8, -0x1

    if-ne v6, v8, :cond_21

    return-void

    :cond_21
    new-array v3, v3, [I

    const/16 v8, 0x10

    aput v8, v3, v2

    aput v5, v3, v4

    const-class v8, [I

    invoke-static {v8, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[[I

    iput-object v3, v1, La;->a:[[[I

    new-array v3, v5, [I

    const/4 v8, 0x0

    :goto_b
    if-ge v8, v5, :cond_29

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v9

    iget-object v10, v1, La;->a:[[[I

    new-array v11, v9, [[I

    aput-object v11, v10, v8

    iget v10, v1, La;->d:I

    if-le v9, v10, :cond_22

    iput v9, v1, La;->d:I

    :cond_22
    if-lez v9, :cond_28

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v10

    if-nez v10, :cond_23

    const/16 v10, 0x100

    :cond_23
    aput v10, v3, v8

    const/4 v11, 0x0

    :goto_c
    if-ge v11, v9, :cond_28

    iget-object v12, v1, La;->a:[[[I

    aget-object v12, v12, v8

    new-array v13, v10, [I

    aput-object v13, v12, v11

    const/16 v12, -0x7778

    if-ne v6, v12, :cond_25

    const/4 v12, 0x0

    :goto_d
    if-ge v12, v10, :cond_27

    invoke-static {v0}, Lg;->b(Ljava/io/DataInputStream;)I

    move-result v13

    const/high16 v14, -0x1000000

    and-int v15, v13, v14

    if-eq v15, v14, :cond_24

    iput-boolean v2, v1, La;->a:Z

    :cond_24
    iget-object v14, v1, La;->a:[[[I

    aget-object v14, v14, v8

    aget-object v14, v14, v11

    aput v13, v14, v12

    add-int/lit8 v12, v12, 0x1

    goto :goto_d

    :cond_25
    const/16 v12, 0x4444

    if-ne v6, v12, :cond_27

    const/4 v12, 0x0

    :goto_e
    if-ge v12, v10, :cond_27

    invoke-static {v0}, Lg;->a(Ljava/io/DataInputStream;)I

    move-result v13

    const v14, 0xf000

    and-int v15, v13, v14

    if-eq v15, v14, :cond_26

    iput-boolean v2, v1, La;->a:Z

    :cond_26
    iget-object v14, v1, La;->a:[[[I

    aget-object v14, v14, v8

    aget-object v14, v14, v11

    shl-int/lit8 v16, v15, 0x10

    shl-int/lit8 v15, v15, 0xc

    or-int v15, v16, v15

    const/16 v16, 0x1

    and-int/lit16 v2, v13, 0xf00

    shl-int/lit8 v17, v2, 0xc

    or-int v15, v15, v17

    shl-int/lit8 v2, v2, 0x8

    or-int/2addr v2, v15

    and-int/lit16 v15, v13, 0xf0

    shl-int/lit8 v17, v15, 0x8

    or-int v2, v2, v17

    shl-int/lit8 v15, v15, 0x4

    or-int/2addr v2, v15

    and-int/lit8 v13, v13, 0xf

    shl-int/lit8 v15, v13, 0x4

    or-int/2addr v2, v15

    or-int/2addr v2, v13

    aput v2, v14, v12

    add-int/lit8 v12, v12, 0x1

    const/4 v2, 0x1

    goto :goto_e

    :cond_27
    const/16 v16, 0x1

    add-int/lit8 v11, v11, 0x1

    const/4 v2, 0x1

    goto :goto_c

    :cond_28
    const/16 v16, 0x1

    add-int/lit8 v8, v8, 0x1

    const/4 v2, 0x1

    goto/16 :goto_b

    :cond_29
    const/16 v16, 0x1

    iget v2, v1, La;->d:I

    if-lez v2, :cond_2b

    invoke-static {v0}, Lg;->a(Ljava/io/DataInputStream;)S

    move-result v2

    iput-short v2, v1, La;->a:S

    iget-short v2, v1, La;->a:S

    const/16 v6, 0x64f0

    if-ne v2, v6, :cond_2b

    new-array v2, v5, [I

    iput-object v2, v1, La;->b:[I

    new-array v2, v5, [I

    iput-object v2, v1, La;->c:[I

    const/4 v2, 0x0

    :goto_f
    if-ge v2, v5, :cond_2b

    aget v6, v3, v2

    add-int/lit8 v6, v6, -0x1

    iget-object v7, v1, La;->b:[I

    aput v16, v7, v2

    iget-object v7, v1, La;->c:[I

    aput v4, v7, v2
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :goto_10
    iget-object v7, v1, La;->b:[I

    if-eqz v6, :cond_2a

    shr-int/lit8 v6, v6, 0x1

    :try_start_3
    aget v8, v7, v2

    shl-int/lit8 v8, v8, 0x1

    aput v8, v7, v2

    iget-object v7, v1, La;->c:[I

    aget v8, v7, v2

    add-int/lit8 v8, v8, 0x1

    aput v8, v7, v2

    goto :goto_10

    :cond_2a
    aget v6, v7, v2

    add-int/lit8 v6, v6, -0x1

    aput v6, v7, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_f

    :cond_2b
    iget v2, v1, La;->b:I

    if-lez v2, :cond_2d

    iget v2, v1, La;->b:I

    new-array v2, v2, [I

    iput-object v2, v1, La;->d:[I

    iget v2, v1, La;->b:I

    new-array v2, v2, [[B

    const/4 v3, 0x0

    const/4 v5, 0x0

    :goto_11
    iget v6, v1, La;->b:I

    if-ge v3, v6, :cond_2c

    invoke-static {v0}, Lg;->a(Ljava/io/DataInputStream;)I

    move-result v6

    new-array v7, v6, [B

    aput-object v7, v2, v3

    aget-object v7, v2, v3

    invoke-virtual {v0, v7, v4, v6}, Ljava/io/DataInputStream;->read([BII)I

    iget-object v7, v1, La;->d:[I

    aput v5, v7, v3

    add-int/2addr v5, v6

    add-int/lit8 v3, v3, 0x1

    goto :goto_11

    :cond_2c
    new-array v0, v5, [B

    iput-object v0, v1, La;->o:[B

    const/4 v0, 0x0

    :goto_12
    iget v3, v1, La;->b:I

    if-ge v0, v3, :cond_2d

    aget-object v3, v2, v0

    iget-object v5, v1, La;->o:[B

    iget-object v6, v1, La;->d:[I

    aget v6, v6, v0

    aget-object v7, v2, v0

    array-length v7, v7

    invoke-static {v3, v4, v5, v6, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_12

    :cond_2d
    return-void

    :catch_0
    move-exception v0

    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    const-string v4, "ASprite.Load()"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method

.method final b(Ljavax/microedition/lcdui/Graphics;IIII)V
    .locals 20

    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v8, p3

    move/from16 v9, p4

    iget-object v2, v0, La;->d:[B

    aget-byte v2, v2, v1

    and-int/lit16 v2, v2, 0xff

    sput v2, La;->f:I

    iget-object v2, v0, La;->e:[B

    aget-byte v2, v2, v1

    and-int/lit16 v2, v2, 0xff

    sput v2, La;->g:I

    sget v2, La;->f:I

    if-lez v2, :cond_1a

    sget v2, La;->g:I

    if-gtz v2, :cond_0

    goto/16 :goto_7

    :cond_0
    invoke-virtual/range {p1 .. p1}, Ljavax/microedition/lcdui/Graphics;->getClipX()I

    move-result v2

    invoke-virtual/range {p1 .. p1}, Ljavax/microedition/lcdui/Graphics;->getClipY()I

    move-result v3

    invoke-virtual/range {p1 .. p1}, Ljavax/microedition/lcdui/Graphics;->getClipWidth()I

    move-result v4

    invoke-virtual/range {p1 .. p1}, Ljavax/microedition/lcdui/Graphics;->getClipHeight()I

    move-result v5

    iget-object v6, v0, La;->d:[B

    aget-byte v6, v6, v1

    and-int/lit16 v6, v6, 0xff

    iget-object v7, v0, La;->e:[B

    aget-byte v7, v7, v1

    and-int/lit16 v7, v7, 0xff

    add-int/2addr v6, v8

    if-lt v6, v2, :cond_1a

    add-int v6, v9, v7

    if-lt v6, v3, :cond_1a

    add-int/2addr v2, v4

    if-ge v8, v2, :cond_1a

    add-int/2addr v3, v5

    if-lt v9, v3, :cond_1

    goto/16 :goto_7

    :cond_1
    iget-object v2, v0, La;->a:[[Ljavax/microedition/lcdui/Image;

    const/4 v3, 0x0

    const/high16 v4, 0x20000000

    const/4 v5, 0x0

    if-eqz v2, :cond_6

    iget v2, v0, La;->a:I

    and-int/2addr v2, v4

    if-nez v2, :cond_2

    iget-object v2, v0, La;->a:[[Ljavax/microedition/lcdui/Image;

    array-length v2, v2

    iget v6, v0, La;->e:I

    if-le v2, v6, :cond_6

    iget-object v2, v0, La;->a:[[Ljavax/microedition/lcdui/Image;

    iget v6, v0, La;->e:I

    aget-object v2, v2, v6

    if-eqz v2, :cond_6

    iget-object v2, v0, La;->a:[[Ljavax/microedition/lcdui/Image;

    iget v6, v0, La;->e:I

    aget-object v2, v2, v6

    aget-object v2, v2, v1

    if-eqz v2, :cond_6

    :cond_2
    iget v2, v0, La;->a:I

    and-int/2addr v2, v4

    if-eqz v2, :cond_5

    iget v2, v0, La;->a:I

    and-int/lit8 v2, v2, 0x4

    if-eqz v2, :cond_4

    iget v2, v0, La;->e:I

    iget-object v3, v0, La;->a:[[Ljavax/microedition/lcdui/Image;

    iget-object v6, v0, La;->c:[B

    aget-byte v6, v6, v1

    aget-object v3, v3, v6

    array-length v3, v3

    if-lt v2, v3, :cond_3

    iput v5, v0, La;->e:I

    :cond_3
    iget-object v2, v0, La;->a:[[Ljavax/microedition/lcdui/Image;

    iget-object v3, v0, La;->c:[B

    aget-byte v3, v3, v1

    aget-object v2, v2, v3

    iget v3, v0, La;->e:I

    aget-object v3, v2, v3

    goto/16 :goto_0

    :cond_4
    iget-object v2, v0, La;->a:[[Ljavax/microedition/lcdui/Image;

    aget-object v2, v2, v5

    iget v3, v0, La;->e:I

    aget-object v3, v2, v3

    goto/16 :goto_0

    :cond_5
    iget-object v2, v0, La;->a:[[Ljavax/microedition/lcdui/Image;

    iget v6, v0, La;->e:I

    aget-object v2, v2, v6

    if-eqz v2, :cond_a

    iget-object v2, v0, La;->a:[[Ljavax/microedition/lcdui/Image;

    iget v3, v0, La;->e:I

    aget-object v2, v2, v3

    aget-object v3, v2, v1

    goto :goto_0

    :cond_6
    iget v2, v0, La;->j:I

    const-string v6, "DecodeImage() FAILED !"

    if-ltz v2, :cond_10

    iget v2, v0, La;->e:I

    sput v2, La;->h:I

    iget v2, v0, La;->i:I

    add-int/2addr v2, v1

    sget v7, La;->h:I

    iget v10, v0, La;->b:I

    mul-int v7, v7, v10

    add-int/2addr v2, v7

    sget-object v7, La;->b:[[Ljavax/microedition/lcdui/Image;

    iget v10, v0, La;->j:I

    aget-object v7, v7, v10

    aget-object v7, v7, v2

    if-nez v7, :cond_9

    sget-object v7, La;->f:[I

    iget v10, v0, La;->j:I

    aget v7, v7, v10

    sget-object v10, La;->a:[[S

    iget v11, v0, La;->j:I

    aget-object v10, v10, v11

    aget-short v10, v10, v7

    if-ltz v10, :cond_7

    sget-object v11, La;->b:[[Ljavax/microedition/lcdui/Image;

    iget v12, v0, La;->j:I

    aget-object v11, v11, v12

    aput-object v3, v11, v10

    :cond_7
    sget-object v3, La;->a:[[S

    iget v10, v0, La;->j:I

    aget-object v3, v3, v10

    int-to-short v10, v2

    aput-short v10, v3, v7

    sget-object v3, La;->f:[I

    iget v7, v0, La;->j:I

    sget-object v10, La;->f:[I

    iget v11, v0, La;->j:I

    aget v10, v10, v11

    const/4 v11, 0x1

    add-int/2addr v10, v11

    sget-object v12, La;->g:[I

    iget v13, v0, La;->j:I

    aget v12, v12, v13

    rem-int/2addr v10, v12

    aput v10, v3, v7

    invoke-direct {v0, v1}, La;->a(I)[I

    move-result-object v3

    if-nez v3, :cond_8

    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v1, v6}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void

    :cond_8
    sget-object v6, La;->b:[[Ljavax/microedition/lcdui/Image;

    iget v7, v0, La;->j:I

    aget-object v6, v6, v7

    sget v7, La;->f:I

    sget v10, La;->g:I

    invoke-static {v3, v7, v10, v11}, Ljavax/microedition/lcdui/Image;->createRGBImage([IIIZ)Ljavax/microedition/lcdui/Image;

    move-result-object v3

    aput-object v3, v6, v2

    :cond_9
    sget-object v3, La;->b:[[Ljavax/microedition/lcdui/Image;

    iget v6, v0, La;->j:I

    aget-object v3, v3, v6

    aget-object v3, v3, v2

    :cond_a
    :goto_0
    move-object v2, v3

    if-nez v2, :cond_b

    return-void

    :cond_b
    sget v3, La;->f:I

    sget v6, La;->g:I

    iget v7, v0, La;->a:I

    and-int/2addr v4, v7

    if-eqz v4, :cond_c

    iget-object v4, v0, La;->a:[B

    aget-byte v4, v4, v1

    and-int/lit16 v5, v4, 0xff

    iget-object v4, v0, La;->b:[B

    aget-byte v1, v4, v1

    and-int/lit16 v1, v1, 0xff

    move v4, v5

    move v5, v3

    move v3, v4

    move v4, v1

    goto :goto_1

    :cond_c
    invoke-virtual {v2}, Ljavax/microedition/lcdui/Image;->getWidth()I

    move-result v3

    invoke-virtual {v2}, Ljavax/microedition/lcdui/Image;->getHeight()I

    move-result v6

    move v5, v3

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_1
    and-int/lit8 v1, p5, 0x1

    if-eqz v1, :cond_e

    and-int/lit8 v1, p5, 0x2

    if-eqz v1, :cond_d

    const/4 v7, 0x3

    const/4 v10, 0x0

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v10}, Ljavax/microedition/lcdui/Graphics;->drawRegion(Ljavax/microedition/lcdui/Image;IIIIIIII)V

    return-void

    :cond_d
    const/4 v7, 0x2

    const/4 v10, 0x0

    move-object/from16 v1, p1

    move/from16 v8, p3

    move/from16 v9, p4

    invoke-virtual/range {v1 .. v10}, Ljavax/microedition/lcdui/Graphics;->drawRegion(Ljavax/microedition/lcdui/Image;IIIIIIII)V

    return-void

    :cond_e
    and-int/lit8 v1, p5, 0x2

    if-eqz v1, :cond_f

    const/4 v7, 0x1

    const/4 v10, 0x0

    move-object/from16 v1, p1

    move/from16 v8, p3

    move/from16 v9, p4

    invoke-virtual/range {v1 .. v10}, Ljavax/microedition/lcdui/Graphics;->drawRegion(Ljavax/microedition/lcdui/Image;IIIIIIII)V

    return-void

    :cond_f
    const/4 v7, 0x0

    const/4 v10, 0x0

    move-object/from16 v1, p1

    move/from16 v8, p3

    move/from16 v9, p4

    invoke-virtual/range {v1 .. v10}, Ljavax/microedition/lcdui/Graphics;->drawRegion(Ljavax/microedition/lcdui/Image;IIIIIIII)V

    return-void

    :cond_10
    invoke-direct {v0, v1}, La;->a(I)[I

    move-result-object v12

    sget v14, La;->f:I

    sget v8, La;->g:I

    if-nez v12, :cond_11

    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v1, v6}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void

    :cond_11
    and-int/lit8 v1, p5, 0x1

    if-eqz v1, :cond_13

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_2
    if-ge v1, v8, :cond_13

    add-int/lit8 v3, v14, -0x1

    add-int/2addr v3, v2

    move v4, v2

    :goto_3
    if-ge v4, v3, :cond_12

    aget v6, v12, v4

    aget v7, v12, v3

    aput v7, v12, v4

    aput v6, v12, v3

    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v3, v3, -0x1

    goto :goto_3

    :cond_12
    add-int/2addr v2, v14

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_13
    and-int/lit8 v1, p5, 0x2

    if-eqz v1, :cond_14

    new-array v1, v14, [I

    add-int/lit8 v2, v8, -0x1

    mul-int v2, v2, v14

    const/4 v3, 0x0

    :goto_4
    if-ge v3, v2, :cond_14

    invoke-static {v12, v3, v1, v5, v14}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-static {v12, v2, v12, v3, v14}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-static {v1, v5, v12, v2, v14}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v3, v14

    sub-int/2addr v2, v14

    goto :goto_4

    :cond_14
    sget-object v1, Lg;->a:Ljavax/microedition/lcdui/Graphics;

    move-object/from16 v11, p1

    if-ne v11, v1, :cond_19

    if-gez p3, :cond_15

    add-int v1, v14, p3

    const/4 v15, 0x0

    goto :goto_5

    :cond_15
    move/from16 v15, p3

    move v1, v14

    :goto_5
    if-gez p4, :cond_16

    add-int v8, v8, p4

    const/4 v9, 0x0

    goto :goto_6

    :cond_16
    move/from16 v9, p4

    :goto_6
    add-int v2, v15, v1

    const/16 v3, 0xf0

    if-lt v2, v3, :cond_17

    add-int/lit16 v2, v15, -0xf0

    add-int/2addr v2, v1

    sub-int/2addr v1, v2

    :cond_17
    move/from16 v17, v1

    add-int v1, v9, v8

    const/16 v2, 0x190

    if-lt v1, v2, :cond_18

    add-int/lit16 v1, v9, -0x190

    add-int/2addr v1, v8

    sub-int/2addr v8, v1

    :cond_18
    move/from16 v18, v8

    if-lez v17, :cond_1a

    if-lez v18, :cond_1a

    sub-int v1, v15, p3

    sub-int v2, v9, p4

    mul-int v2, v2, v14

    add-int v13, v1, v2

    iget-boolean v1, v0, La;->a:Z

    move/from16 v19, v1

    move/from16 v16, v9

    invoke-virtual/range {v11 .. v19}, Ljavax/microedition/lcdui/Graphics;->drawRGB([IIIIIIIZ)V

    return-void

    :cond_19
    const/4 v3, 0x0

    iget-boolean v9, v0, La;->a:Z

    move v7, v14

    move-object/from16 v1, p1

    move/from16 v5, p3

    move/from16 v6, p4

    move-object v2, v12

    move v4, v14

    invoke-virtual/range {v1 .. v9}, Ljavax/microedition/lcdui/Graphics;->drawRGB([IIIIIIIZ)V

    :cond_1a
    :goto_7
    return-void
.end method

.method final c(II)I
    .locals 2

    iget v0, p0, La;->a:I

    const/high16 v1, 0x40000

    or-int/2addr v0, v1

    iget-object v1, p0, La;->f:[S

    if-nez v0, :cond_0

    aget-short p1, v1, p1

    add-int/2addr p1, p2

    mul-int/lit8 p1, p1, 0x5

    goto :goto_0

    :cond_0
    aget-short p1, v1, p1

    add-int/2addr p1, p2

    mul-int/lit8 p1, p1, 0x7

    :goto_0
    iget-object p2, p0, La;->n:[B

    aget-byte p2, p2, p1

    and-int/lit16 p2, p2, 0xff

    iget-object v0, p0, La;->n:[B

    add-int/lit8 p1, p1, 0x6

    aget-byte p1, v0, p1

    and-int/lit16 p1, p1, 0xc0

    shl-int/lit8 p1, p1, 0x2

    or-int/2addr p1, p2

    invoke-direct {p0, p1}, La;->c(I)I

    move-result p1

    return p1
.end method

.method final c()V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, La;->a:[[Ljavax/microedition/lcdui/Image;

    return-void
.end method

.method final c(I)V
    .locals 4

    sget-object v0, La;->e:[I

    aget v0, v0, p1

    iput v0, p0, La;->i:I

    sget-object v0, La;->e:[I

    aget v1, v0, p1

    iget v2, p0, La;->d:I

    iget v3, p0, La;->b:I

    mul-int v2, v2, v3

    add-int/2addr v1, v2

    aput v1, v0, p1

    iput p1, p0, La;->j:I

    return-void
.end method
