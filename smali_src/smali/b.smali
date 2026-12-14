.class public final Lb;
.super Ljava/lang/Thread;

# interfaces
.implements Ljavax/microedition/media/PlayerListener;


# static fields
.field static a:I

.field private static a:Ljava/io/ByteArrayInputStream;

.field public static a:Z

.field private static a:[B

.field private static a:[Ljavax/microedition/media/Player;

.field private static a:[Z

.field private static a:[[B

.field private static a:[[I

.field static b:I

.field private static b:Z

.field private static b:[B

.field private static b:[Z

.field public static c:I

.field private static c:Z

.field public static d:I

.field public static e:I

.field public static f:I

.field private static g:I


# instance fields
.field private a:Ljavax/microedition/media/Player;

.field private a:Ljavax/microedition/media/control/VolumeControl;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    const/16 v0, 0x14

    new-array v1, v0, [Z

    fill-array-data v1, :array_0

    sput-object v1, Lb;->a:[Z

    new-array v1, v0, [Z

    fill-array-data v1, :array_1

    sput-object v1, Lb;->b:[Z

    new-array v0, v0, [[I

    const/4 v1, 0x0

    filled-new-array {v1, v1}, [I

    move-result-object v2

    aput-object v2, v0, v1

    filled-new-array {v1, v1}, [I

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v0, v3

    filled-new-array {v1, v1}, [I

    move-result-object v2

    const/4 v4, 0x2

    aput-object v2, v0, v4

    filled-new-array {v1, v1}, [I

    move-result-object v2

    const/4 v5, 0x3

    aput-object v2, v0, v5

    filled-new-array {v1, v1}, [I

    move-result-object v2

    const/4 v5, 0x4

    aput-object v2, v0, v5

    filled-new-array {v1, v1}, [I

    move-result-object v2

    const/4 v5, 0x5

    aput-object v2, v0, v5

    filled-new-array {v1, v1}, [I

    move-result-object v2

    const/4 v5, 0x6

    aput-object v2, v0, v5

    filled-new-array {v1, v3}, [I

    move-result-object v2

    const/4 v5, 0x7

    aput-object v2, v0, v5

    filled-new-array {v1, v3}, [I

    move-result-object v2

    const/16 v5, 0x8

    aput-object v2, v0, v5

    filled-new-array {v1, v3}, [I

    move-result-object v2

    const/16 v5, 0x9

    aput-object v2, v0, v5

    filled-new-array {v1, v3}, [I

    move-result-object v2

    const/16 v5, 0xa

    aput-object v2, v0, v5

    filled-new-array {v1, v3}, [I

    move-result-object v2

    const/16 v5, 0xb

    aput-object v2, v0, v5

    filled-new-array {v1, v3}, [I

    move-result-object v2

    const/16 v5, 0xc

    aput-object v2, v0, v5

    filled-new-array {v1, v3}, [I

    move-result-object v2

    const/16 v5, 0xd

    aput-object v2, v0, v5

    filled-new-array {v1, v3}, [I

    move-result-object v2

    const/16 v5, 0xe

    aput-object v2, v0, v5

    filled-new-array {v1, v3}, [I

    move-result-object v2

    const/16 v5, 0xf

    aput-object v2, v0, v5

    filled-new-array {v1, v3}, [I

    move-result-object v2

    const/16 v5, 0x10

    aput-object v2, v0, v5

    filled-new-array {v1, v3}, [I

    move-result-object v2

    const/16 v5, 0x11

    aput-object v2, v0, v5

    filled-new-array {v1, v1}, [I

    move-result-object v2

    const/16 v5, 0x12

    aput-object v2, v0, v5

    filled-new-array {v1, v3}, [I

    move-result-object v2

    const/16 v6, 0x13

    aput-object v2, v0, v6

    sput-object v0, Lb;->a:[[I

    new-array v0, v4, [B

    fill-array-data v0, :array_2

    sput-object v0, Lb;->a:[B

    new-array v0, v5, [B

    fill-array-data v0, :array_3

    sput-object v0, Lb;->b:[B

    const/4 v0, -0x1

    sput v0, Lb;->a:I

    sput v0, Lb;->b:I

    const/4 v0, 0x0

    sput-object v0, Lb;->a:Ljava/io/ByteArrayInputStream;

    sput v1, Lb;->g:I

    sput v1, Lb;->c:I

    const/16 v0, 0x28

    sput v0, Lb;->d:I

    const/16 v0, 0x46

    sput v0, Lb;->e:I

    const/16 v0, 0x5a

    sput v0, Lb;->f:I

    sput-boolean v3, Lb;->a:Z

    sput-boolean v1, Lb;->b:Z

    sput-boolean v1, Lb;->c:Z

    return-void

    nop

    :array_0
    .array-data 1
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
    .end array-data

    :array_1
    .array-data 1
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
    .end array-data

    :array_2
    .array-data 1
        0x12t
        0x13t
    .end array-data

    nop

    :array_3
    .array-data 1
        0x0t
        0x1t
        0x2t
        0x3t
        0x4t
        0x5t
        0x6t
        0x7t
        0x8t
        0x9t
        0xat
        0xbt
        0xct
        0xdt
        0xet
        0xft
        0x10t
        0x11t
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method

.method public static a(I)V
    .locals 2

    sget v0, Lb;->a:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    return-void

    :cond_0
    sget-object v0, Lb;->a:[[I

    aget-object v0, v0, p0

    const/4 v1, 0x1

    aget v0, v0, v1

    if-nez v0, :cond_1

    sput p0, Lb;->a:I

    :cond_1
    return-void
.end method

.method public static a(I)Z
    .locals 2

    const/4 v0, 0x0

    if-gtz p0, :cond_0

    return v0

    :cond_0
    sget-object v1, Lb;->a:[[I

    aget-object p0, v1, p0

    const/4 v1, 0x1

    aget p0, p0, v1

    if-nez p0, :cond_1

    return v1

    :cond_1
    return v0
.end method

.method public static b()V
    .locals 3

    const/4 v0, 0x0

    :goto_0
    sget-object v1, Lb;->b:[Z

    array-length v1, v1

    if-ge v0, v1, :cond_0

    sget-object v1, Lb;->b:[Z

    sget-object v2, Lb;->a:[Z

    aget-boolean v2, v2, v0

    xor-int/lit8 v2, v2, 0x1

    aput-boolean v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static b(I)Z
    .locals 1

    if-ltz p0, :cond_1

    sget-object v0, Lb;->b:[Z

    array-length v0, v0

    if-lt p0, v0, :cond_0

    goto :goto_0

    :cond_0
    sget-object v0, Lb;->b:[Z

    aget-boolean p0, v0, p0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method public static d(I)V
    .locals 2

    if-ltz p0, :cond_1

    sget-object v0, Lb;->b:[Z

    array-length v0, v0

    if-lt p0, v0, :cond_0

    goto :goto_0

    :cond_0
    sget-object v0, Lb;->b:[Z

    const/4 v1, 0x1

    aput-boolean v1, v0, p0

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public final a()V
    .locals 3

    sget v0, Lg;->ah:I

    sget v1, Lb;->a:I

    const/4 v2, -0x1

    if-ne v0, v1, :cond_0

    sput v2, Lb;->a:I

    :cond_0
    const/16 v1, 0x65

    sput v1, Lb;->g:I

    if-ltz v0, :cond_5

    iget-object v1, p0, Lb;->a:Ljavax/microedition/media/Player;

    if-nez v1, :cond_1

    goto :goto_3

    :cond_1
    const/16 v1, 0x66

    sput v1, Lb;->g:I

    sget-object v1, Lb;->a:[[I

    aget-object v0, v1, v0

    const/4 v1, 0x1

    aget v0, v0, v1

    if-nez v0, :cond_2

    :try_start_0
    iget-object v0, p0, Lb;->a:Ljavax/microedition/media/Player;

    invoke-interface {v0, p0}, Ljavax/microedition/media/Player;->removePlayerListener(Ljavax/microedition/media/PlayerListener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_2
    :goto_0
    const/16 v0, 0x67

    sput v0, Lb;->g:I

    :try_start_1
    iget-object v0, p0, Lb;->a:Ljavax/microedition/media/Player;

    invoke-interface {v0}, Ljavax/microedition/media/Player;->getState()I

    move-result v0

    const/16 v1, 0x190

    if-ne v0, v1, :cond_3

    iget-object v0, p0, Lb;->a:Ljavax/microedition/media/Player;

    invoke-interface {v0}, Ljavax/microedition/media/Player;->stop()V

    const/16 v0, 0x68

    sput v0, Lb;->g:I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_3
    :goto_1
    :try_start_2
    iget-object v0, p0, Lb;->a:Ljavax/microedition/media/Player;

    invoke-interface {v0}, Ljavax/microedition/media/Player;->getState()I

    move-result v0

    const/16 v1, 0x12c

    if-ne v0, v1, :cond_4

    iget-object v0, p0, Lb;->a:Ljavax/microedition/media/Player;

    invoke-interface {v0}, Ljavax/microedition/media/Player;->deallocate()V

    :cond_4
    iget-object v0, p0, Lb;->a:Ljavax/microedition/media/Player;

    invoke-interface {v0}, Ljavax/microedition/media/Player;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_2

    :catch_2
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_2
    const/16 v0, 0x69

    sput v0, Lb;->g:I

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    const/4 v0, 0x0

    iput-object v0, p0, Lb;->a:Ljavax/microedition/media/Player;

    sput-object v0, Lb;->a:Ljava/io/ByteArrayInputStream;

    sput v2, Lg;->ah:I

    :cond_5
    :goto_3
    return-void
.end method

.method public final a()Z
    .locals 3

    sget v0, Lg;->ah:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    sget-object v0, Lb;->a:[[I

    sget v1, Lg;->ah:I

    aget-object v0, v0, v1

    const/4 v1, 0x1

    aget v0, v0, v1

    if-nez v0, :cond_0

    iget-object v0, p0, Lb;->a:Ljavax/microedition/media/Player;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lb;->a:Ljavax/microedition/media/Player;

    invoke-interface {v0}, Ljavax/microedition/media/Player;->getState()I

    move-result v0

    const/16 v2, 0x190

    if-ne v0, v2, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final b(I)V
    .locals 17

    move/from16 v0, p1

    const/4 v1, 0x1

    const/4 v2, -0x2

    if-ne v0, v2, :cond_1

    sget-boolean v3, Lb;->b:Z

    if-eqz v3, :cond_0

    invoke-virtual/range {p0 .. p0}, Lb;->a()V

    return-void

    :cond_0
    sput-boolean v1, Lb;->b:Z

    goto :goto_0

    :cond_1
    sget-boolean v3, Lb;->c:Z

    if-eqz v3, :cond_2

    invoke-virtual/range {p0 .. p0}, Lb;->a()V

    return-void

    :cond_2
    sput-boolean v1, Lb;->c:Z

    :goto_0
    const/4 v3, 0x0

    sput-object v3, Lb;->a:Ljava/io/ByteArrayInputStream;

    const/16 v4, 0x12

    const/4 v5, 0x2

    const/4 v6, 0x0

    if-ne v0, v2, :cond_3

    :try_start_0
    const-string v7, "/sound1.bin"

    sget-object v8, Lb;->a:[B

    array-length v9, v8

    const/4 v10, 0x2

    const/4 v11, 0x0

    goto :goto_1

    :cond_3
    const-string v7, "/sound.bin"

    sget-object v8, Lb;->b:[B

    array-length v9, v8

    move v11, v0

    const/16 v10, 0x12

    :goto_1
    invoke-static {v7}, Lg;->a(Ljava/lang/String;)V

    sget-object v7, Lg;->a:Ljava/io/DataInputStream;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_4

    :try_start_1
    invoke-virtual {v7}, Ljava/io/DataInputStream;->readUnsignedShort()I

    const/16 v12, 0x15

    new-array v12, v12, [I

    aput v6, v12, v6

    const/4 v13, 0x1

    :goto_2
    add-int/lit8 v14, v10, 0x1

    if-ge v13, v14, :cond_5

    if-ne v0, v2, :cond_4

    const/16 v14, 0x12

    goto :goto_3

    :cond_4
    const/4 v14, 0x0

    :goto_3
    add-int/2addr v14, v13

    invoke-virtual {v7}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v15

    aput v15, v12, v14

    add-int/lit8 v13, v13, 0x1

    goto :goto_2

    :cond_5
    sget-object v0, Lb;->a:[[B

    const/16 v2, 0x14

    if-nez v0, :cond_6

    new-array v0, v2, [[B

    sput-object v0, Lb;->a:[[B

    :cond_6
    sget-object v0, Lb;->a:[Ljavax/microedition/media/Player;

    if-nez v0, :cond_7

    new-array v0, v2, [Ljavax/microedition/media/Player;

    sput-object v0, Lb;->a:[Ljavax/microedition/media/Player;

    move-object/from16 v2, p0

    goto :goto_4

    :cond_7
    invoke-virtual/range {p0 .. p0}, Lb;->a()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3

    move-object/from16 v2, p0

    :try_start_2
    iput-object v3, v2, Lb;->a:Ljavax/microedition/media/Player;

    :goto_4
    const/4 v0, 0x0

    :goto_5
    if-ge v11, v9, :cond_f

    aget-byte v4, v8, v11

    sget-object v10, Lb;->a:[Ljavax/microedition/media/Player;

    aget-object v10, v10, v4

    if-eqz v10, :cond_8

    sget-object v10, Lb;->a:[Ljavax/microedition/media/Player;

    aget-object v10, v10, v4

    invoke-interface {v10}, Ljavax/microedition/media/Player;->close()V

    sget-object v10, Lb;->a:[Ljavax/microedition/media/Player;

    aput-object v3, v10, v4

    :cond_8
    aget v10, v12, v4

    sub-int/2addr v10, v0

    int-to-long v13, v10

    invoke-virtual {v7, v13, v14}, Ljava/io/DataInputStream;->skip(J)J

    add-int/lit8 v0, v4, 0x1

    aget v10, v12, v0

    aget v13, v12, v4

    sub-int/2addr v10, v13

    if-gtz v10, :cond_9

    const v13, 0xffff

    add-int/2addr v10, v13

    add-int/2addr v10, v1

    :cond_9
    new-array v13, v10, [B

    invoke-virtual {v7, v13}, Ljava/io/DataInputStream;->readFully([B)V

    aget v0, v12, v0

    if-gt v10, v1, :cond_a

    sget-object v10, Lb;->a:[Z

    aput-boolean v6, v10, v4

    :cond_a
    sget-object v10, Lb;->a:[Z

    aget-boolean v10, v10, v4

    if-eqz v10, :cond_e

    aget-byte v10, v13, v6

    const/4 v14, 0x3

    const/16 v15, 0x52

    if-ne v10, v15, :cond_b

    aget-byte v10, v13, v1

    const/16 v16, 0x1

    const/16 v1, 0x49

    if-ne v10, v1, :cond_c

    aget-byte v1, v13, v5

    const/16 v10, 0x46

    if-ne v1, v10, :cond_c

    aget-byte v1, v13, v14

    if-ne v1, v10, :cond_c

    sget-object v1, Lb;->a:[[I

    aget-object v1, v1, v4

    aput v16, v1, v6

    goto :goto_6

    :cond_b
    const/16 v16, 0x1

    :cond_c
    aget-byte v1, v13, v6

    const/16 v10, 0x23

    if-ne v1, v10, :cond_d

    aget-byte v1, v13, v16

    const/16 v10, 0x21

    if-ne v1, v10, :cond_d

    aget-byte v1, v13, v5

    const/16 v10, 0x41

    if-ne v1, v10, :cond_d

    aget-byte v1, v13, v14

    const/16 v10, 0x4d

    if-ne v1, v10, :cond_d

    const/4 v1, 0x4

    aget-byte v1, v13, v1

    if-ne v1, v15, :cond_d

    sget-object v1, Lb;->a:[[I

    aget-object v1, v1, v4

    aput v5, v1, v6

    :cond_d
    :goto_6
    sget-object v1, Lb;->a:[[I

    aget-object v1, v1, v4

    aget v1, v1, v16

    sget-object v1, Lb;->a:[[B

    aput-object v13, v1, v4
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_7

    :cond_e
    const/16 v16, 0x1

    :goto_7
    add-int/lit8 v11, v11, 0x1

    const/4 v1, 0x1

    goto/16 :goto_5

    :cond_f
    :try_start_3
    sget-object v0, Lb;->a:Ljava/io/ByteArrayInputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayInputStream;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_8

    :catch_0
    move-exception v0

    :goto_8
    :try_start_4
    sput-object v3, Lb;->a:Ljava/io/ByteArrayInputStream;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    :try_start_5
    invoke-static {}, Lg;->f()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1

    goto :goto_b

    :catch_1
    move-exception v0

    goto :goto_9

    :catch_2
    move-exception v0

    goto :goto_a

    :catch_3
    move-exception v0

    move-object/from16 v2, p0

    goto :goto_a

    :catch_4
    move-exception v0

    move-object/from16 v2, p0

    :goto_9
    move-object v7, v3

    :goto_a
    :try_start_6
    sget-object v0, Lb;->a:Ljava/io/ByteArrayInputStream;

    if-eqz v0, :cond_10

    sget-object v0, Lb;->a:Ljava/io/ByteArrayInputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayInputStream;->close()V

    :cond_10
    if-eqz v7, :cond_11

    invoke-virtual {v7}, Ljava/io/DataInputStream;->close()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_5

    goto :goto_b

    :catch_5
    move-exception v0

    sput-object v3, Lb;->a:Ljava/io/ByteArrayInputStream;

    :cond_11
    :goto_b
    invoke-static {}, Lg;->c()V

    return-void
.end method

.method public final c(I)V
    .locals 13

    const/16 v0, 0xb

    const/16 v1, 0xa

    const/16 v2, 0xc

    if-eq p1, v2, :cond_0

    if-ne p1, v0, :cond_1

    :cond_0
    const/16 p1, 0xa

    :cond_1
    sget v3, Lg;->G:I

    if-nez v3, :cond_2

    return-void

    :cond_2
    sget-object v3, Lb;->a:[Z

    aget-boolean v3, v3, p1

    if-nez v3, :cond_3

    return-void

    :cond_3
    sget-object v3, Lb;->a:[[I

    aget-object v3, v3, p1

    const/4 v4, 0x1

    aget v3, v3, v4

    const/16 v5, 0x190

    if-eqz v3, :cond_4

    iget-object v3, p0, Lb;->a:Ljavax/microedition/media/Player;

    if-eqz v3, :cond_4

    iget-object v3, p0, Lb;->a:Ljavax/microedition/media/Player;

    invoke-interface {v3}, Ljavax/microedition/media/Player;->getState()I

    move-result v3

    if-ne v3, v5, :cond_4

    return-void

    :cond_4
    sget v3, Lg;->ah:I

    if-ltz v3, :cond_5

    sget v3, Lg;->ah:I

    const/4 v6, 0x6

    if-gt v3, v6, :cond_5

    iget-object v3, p0, Lb;->a:Ljavax/microedition/media/Player;

    if-eqz v3, :cond_5

    iget-object v3, p0, Lb;->a:Ljavax/microedition/media/Player;

    invoke-interface {v3}, Ljavax/microedition/media/Player;->getState()I

    move-result v3

    if-ne v3, v5, :cond_5

    if-le p1, v6, :cond_5

    return-void

    :cond_5
    const/4 v3, 0x0

    :try_start_0
    sput v3, Lb;->g:I

    sget v6, Lg;->ah:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3

    const/16 v7, 0x64

    const-string v8, "VolumeControl"

    if-eq p1, v6, :cond_e

    const/16 v6, 0x64

    :cond_6
    add-int/lit8 v6, v6, -0x14

    :try_start_1
    iget-object v9, p0, Lb;->a:Ljavax/microedition/media/Player;

    if-eqz v9, :cond_7

    iget-object v9, p0, Lb;->a:Ljavax/microedition/media/Player;

    invoke-interface {v9, v8}, Ljavax/microedition/media/Controllable;->getControl(Ljava/lang/String;)Ljavax/microedition/media/Control;

    move-result-object v9

    check-cast v9, Ljavax/microedition/media/control/VolumeControl;

    invoke-interface {v9, v6}, Ljavax/microedition/media/control/VolumeControl;->setLevel(I)I

    :cond_7
    if-gtz v6, :cond_6

    invoke-virtual {p0}, Lb;->a()V

    sput v4, Lb;->g:I

    const/4 v6, 0x2

    sput v6, Lb;->g:I

    sget-object v9, Lb;->a:[[I

    aget-object v9, v9, p1

    aget v9, v9, v4
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3

    const-string v10, "audio/midi"

    const/4 v11, 0x0

    if-nez v9, :cond_9

    :try_start_2
    new-instance v6, Ljava/io/ByteArrayInputStream;

    sget-object v9, Lb;->a:[[B

    aget-object v9, v9, p1

    invoke-direct {v6, v9}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    sput-object v6, Lb;->a:Ljava/io/ByteArrayInputStream;

    sget-object v6, Lb;->a:Ljava/io/ByteArrayInputStream;

    invoke-static {v6, v10}, Ljavax/microedition/media/Manager;->createPlayer(Ljava/io/InputStream;Ljava/lang/String;)Ljavax/microedition/media/Player;

    move-result-object v6

    iput-object v6, p0, Lb;->a:Ljavax/microedition/media/Player;

    iget-object v6, p0, Lb;->a:Ljavax/microedition/media/Player;

    invoke-interface {v6}, Ljavax/microedition/media/Player;->getState()I

    move-result v6
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_3

    if-ne v6, v5, :cond_8

    :try_start_3
    sget-object p1, Lb;->a:Ljava/io/ByteArrayInputStream;

    invoke-virtual {p1}, Ljava/io/ByteArrayInputStream;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    :goto_0
    :try_start_4
    sput-object v11, Lb;->a:Ljava/io/ByteArrayInputStream;

    invoke-virtual {p0}, Lb;->a()V

    iput-object v11, p0, Lb;->a:Ljavax/microedition/media/Player;

    return-void

    :cond_8
    iget-object v5, p0, Lb;->a:Ljavax/microedition/media/Player;

    invoke-interface {v5}, Ljavax/microedition/media/Player;->realize()V

    :goto_1
    iget-object v5, p0, Lb;->a:Ljavax/microedition/media/Player;

    invoke-interface {v5}, Ljavax/microedition/media/Player;->prefetch()V

    goto :goto_6

    :cond_9
    sget-object v9, Lb;->a:[[I

    aget-object v9, v9, p1

    aget v9, v9, v4

    if-ne v9, v4, :cond_d

    sput-object v11, Lb;->a:Ljava/io/ByteArrayInputStream;

    new-instance v9, Ljava/io/ByteArrayInputStream;

    sget-object v12, Lb;->a:[[B

    aget-object v12, v12, p1

    invoke-direct {v9, v12}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    sput-object v9, Lb;->a:Ljava/io/ByteArrayInputStream;

    sget-object v9, Lb;->a:[[I

    aget-object v9, v9, p1

    aget v9, v9, v3

    if-ne v9, v4, :cond_a

    sget-object v6, Lb;->a:Ljava/io/ByteArrayInputStream;

    const-string v9, "audio/x-wav"

    :goto_2
    invoke-static {v6, v9}, Ljavax/microedition/media/Manager;->createPlayer(Ljava/io/InputStream;Ljava/lang/String;)Ljavax/microedition/media/Player;

    move-result-object v6

    :goto_3
    iput-object v6, p0, Lb;->a:Ljavax/microedition/media/Player;

    goto :goto_4

    :cond_a
    sget-object v9, Lb;->a:[[I

    aget-object v9, v9, p1

    aget v9, v9, v3

    if-ne v9, v6, :cond_b

    sget-object v6, Lb;->a:Ljava/io/ByteArrayInputStream;

    const-string v9, "audio/amr"

    goto :goto_2

    :cond_b
    sget-object v6, Lb;->a:Ljava/io/ByteArrayInputStream;

    invoke-static {v6, v10}, Ljavax/microedition/media/Manager;->createPlayer(Ljava/io/InputStream;Ljava/lang/String;)Ljavax/microedition/media/Player;

    move-result-object v6

    goto :goto_3

    :goto_4
    iget-object v6, p0, Lb;->a:Ljavax/microedition/media/Player;

    invoke-interface {v6}, Ljavax/microedition/media/Player;->getState()I

    move-result v6
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_3

    if-ne v6, v5, :cond_c

    :try_start_5
    sget-object p1, Lb;->a:Ljava/io/ByteArrayInputStream;

    invoke-virtual {p1}, Ljava/io/ByteArrayInputStream;->close()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1

    goto :goto_5

    :catch_1
    move-exception p1

    :goto_5
    :try_start_6
    sput-object v11, Lb;->a:Ljava/io/ByteArrayInputStream;

    invoke-virtual {p0}, Lb;->a()V

    iput-object v11, p0, Lb;->a:Ljavax/microedition/media/Player;

    return-void

    :cond_c
    iget-object v5, p0, Lb;->a:Ljavax/microedition/media/Player;

    invoke-interface {v5}, Ljavax/microedition/media/Player;->realize()V

    goto :goto_1

    :cond_d
    sget-object v5, Lb;->a:[Ljavax/microedition/media/Player;

    aget-object v5, v5, p1

    iput-object v5, p0, Lb;->a:Ljavax/microedition/media/Player;
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_3

    :goto_6
    :try_start_7
    sget-object v5, Lb;->a:Ljava/io/ByteArrayInputStream;

    invoke-virtual {v5}, Ljava/io/ByteArrayInputStream;->close()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_2

    goto :goto_7

    :catch_2
    move-exception v5

    :goto_7
    :try_start_8
    sput-object v11, Lb;->a:Ljava/io/ByteArrayInputStream;

    const/4 v5, 0x3

    sput v5, Lb;->g:I

    :cond_e
    iget-object v5, p0, Lb;->a:Ljavax/microedition/media/Player;

    if-eqz v5, :cond_11

    iget-object v5, p0, Lb;->a:Ljavax/microedition/media/Player;

    invoke-interface {v5, v8}, Ljavax/microedition/media/Controllable;->getControl(Ljava/lang/String;)Ljavax/microedition/media/Control;

    move-result-object v5

    check-cast v5, Ljavax/microedition/media/control/VolumeControl;

    iput-object v5, p0, Lb;->a:Ljavax/microedition/media/control/VolumeControl;

    const/16 v5, 0x8

    sput v5, Lb;->g:I

    iget-object v5, p0, Lb;->a:Ljavax/microedition/media/control/VolumeControl;

    sget v6, Lg;->G:I

    invoke-interface {v5, v6}, Ljavax/microedition/media/control/VolumeControl;->setLevel(I)I

    const/16 v5, 0x9

    sput v5, Lb;->g:I

    sget-object v5, Lb;->a:[[I

    aget-object v5, v5, p1

    aget v4, v5, v4

    if-nez v4, :cond_f

    iget-object v4, p0, Lb;->a:Ljavax/microedition/media/Player;

    invoke-interface {v4, p0}, Ljavax/microedition/media/Player;->addPlayerListener(Ljavax/microedition/media/PlayerListener;)V

    :cond_f
    sput v1, Lb;->g:I

    sput v0, Lb;->g:I

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    iget-object v0, p0, Lb;->a:Ljavax/microedition/media/Player;

    invoke-interface {v0}, Ljavax/microedition/media/Player;->start()V

    :cond_10
    add-int/lit8 v3, v3, 0x14

    iget-object v0, p0, Lb;->a:Ljavax/microedition/media/Player;

    invoke-interface {v0, v8}, Ljavax/microedition/media/Controllable;->getControl(Ljava/lang/String;)Ljavax/microedition/media/Control;

    move-result-object v0

    check-cast v0, Ljavax/microedition/media/control/VolumeControl;

    invoke-interface {v0, v3}, Ljavax/microedition/media/control/VolumeControl;->setLevel(I)I

    if-lt v3, v7, :cond_10

    sput v2, Lb;->g:I

    sput p1, Lg;->ah:I
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_3

    :cond_11
    return-void

    :catch_3
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    invoke-virtual {p0}, Lb;->a()V

    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "ss = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    sget v1, Lb;->g:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method

.method public final playerUpdate(Ljavax/microedition/media/Player;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 0

    :try_start_0
    sget p1, Lg;->ah:I

    invoke-static {p1}, Lb;->d(I)V

    const-string p1, "endOfMedia"

    if-eq p2, p1, :cond_2

    const-string p1, "error"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, "stopped"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x64

    sput p1, Lb;->g:I

    invoke-virtual {p0}, Lb;->a()V

    const/16 p1, 0x6e

    sput p1, Lb;->g:I

    :cond_1
    return-void

    :cond_2
    :goto_0
    invoke-virtual {p0}, Lb;->a()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    :goto_1
    return-void
.end method

.method public final declared-synchronized run()V
    .locals 3

    monitor-enter p0

    :goto_0
    :try_start_0
    sget-boolean v0, Lb;->a:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_3

    :try_start_1
    sget v0, Lb;->b:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    invoke-virtual {p0}, Lb;->a()V

    sget v0, Lg;->ah:I

    sput v0, Lb;->b:I

    goto :goto_1

    :cond_0
    sget v0, Lb;->a:I

    if-eq v0, v1, :cond_2

    sget-object v0, Lb;->a:[Z

    sget v2, Lb;->a:I

    aget-boolean v0, v0, v2

    if-eqz v0, :cond_1

    sget v0, Lb;->a:I

    invoke-virtual {p0, v0}, Lb;->c(I)V

    invoke-virtual {p0}, Lb;->a()Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    sput v1, Lb;->a:I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catch_0
    move-exception v0

    :try_start_2
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :cond_2
    :goto_1
    const/16 v0, 0x1f4

    :try_start_3
    invoke-static {v0}, Lg;->a(I)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_0

    :catch_1
    move-exception v0

    goto :goto_0

    :cond_3
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_3

    :goto_2
    throw v0

    :goto_3
    goto :goto_2
.end method
