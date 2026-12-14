.class public LGloftHAWX;
.super Ljavax/microedition/midlet/MIDlet;


# static fields
.field private static a:J

.field private static a:Lg;

.field public static a:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-wide v0, 0x2004111520041115L

    sput-wide v0, LGloftHAWX;->a:J

    return-void
.end method

.method public constructor <init>()V
    .locals 4

    invoke-direct {p0}, Ljavax/microedition/midlet/MIDlet;-><init>()V

    sget-wide v0, LGloftHAWX;->a:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    sput-wide v0, LGloftHAWX;->a:J

    return-void
.end method


# virtual methods
.method public destroyApp(Z)V
    .locals 1

    invoke-static {p0}, Ljavax/microedition/lcdui/Display;->getDisplay(Ljavax/microedition/midlet/MIDlet;)Ljavax/microedition/lcdui/Display;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljavax/microedition/lcdui/Display;->setCurrent(Ljavax/microedition/lcdui/Displayable;)V

    sget-object p1, LGloftHAWX;->a:Lg;

    if-eqz p1, :cond_0

    sput-object v0, LGloftHAWX;->a:Lg;

    :cond_0
    invoke-virtual {p0}, Ljavax/microedition/midlet/MIDlet;->notifyDestroyed()V

    return-void
.end method

.method public pauseApp()V
    .locals 0

    invoke-virtual {p0}, Ljavax/microedition/midlet/MIDlet;->notifyPaused()V

    return-void
.end method

.method public startApp()V
    .locals 2

    sget-object v0, LGloftHAWX;->a:Lg;

    if-nez v0, :cond_0

    new-instance v0, Lg;

    invoke-direct {v0, p0}, Lg;-><init>(LGloftHAWX;)V

    sput-object v0, LGloftHAWX;->a:Lg;

    const-string v0, "MIDlet-Version"

    invoke-virtual {p0, v0}, Ljavax/microedition/midlet/MIDlet;->getAppProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, LGloftHAWX;->a:Ljava/lang/String;

    return-void

    :cond_0
    invoke-static {p0}, Ljavax/microedition/lcdui/Display;->getDisplay(Ljavax/microedition/midlet/MIDlet;)Ljavax/microedition/lcdui/Display;

    move-result-object v0

    sget-object v1, LGloftHAWX;->a:Lg;

    invoke-virtual {v0, v1}, Ljavax/microedition/lcdui/Display;->setCurrent(Ljavax/microedition/lcdui/Displayable;)V

    return-void
.end method
