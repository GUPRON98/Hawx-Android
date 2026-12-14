package javax.microedition.lcdui;

import android.graphics.Bitmap;

public abstract class Canvas extends Displayable {
    public static final int UP = 1;
    public static final int DOWN = 6;
    public static final int LEFT = 2;
    public static final int RIGHT = 5;
    public static final int FIRE = 8;
    public static final int GAME_A = 9;
    public static final int GAME_B = 10;
    public static final int GAME_C = 11;
    public static final int GAME_D = 12;

    public static final int KEY_NUM0 = 48;
    public static final int KEY_NUM1 = 49;
    public static final int KEY_NUM2 = 50;
    public static final int KEY_NUM3 = 51;
    public static final int KEY_NUM4 = 52;
    public static final int KEY_NUM5 = 53;
    public static final int KEY_NUM6 = 54;
    public static final int KEY_NUM7 = 55;
    public static final int KEY_NUM8 = 56;
    public static final int KEY_NUM9 = 57;
    public static final int KEY_STAR = 42;
    public static final int KEY_POUND = 35;

    public static volatile Canvas currentInstance;
    public static volatile Bitmap frontBitmap;
    public static volatile Bitmap backBitmap;
    public static volatile Bitmap displayBitmap;
    public static final Object swapLock = new Object();
    public static Graphics displayGraphics;
    public static volatile long frameCounter = 0;

    private volatile boolean repaintRequested = false;

    static {
        // Sony Ericsson X1i WVGA Touch: 480x800 Double Buffered
        frontBitmap = Bitmap.createBitmap(480, 800, Bitmap.Config.ARGB_8888);
        backBitmap = Bitmap.createBitmap(480, 800, Bitmap.Config.ARGB_8888);
        displayBitmap = frontBitmap;
        displayGraphics = new Graphics(backBitmap);
    }

    public Canvas() {
        currentInstance = this;
    }

    @Override
    public int getWidth() {
        return 480;
    }

    @Override
    public int getHeight() {
        return 800;
    }

    public boolean hasPointerEvents() {
        return true;
    }

    public boolean hasPointerMotionEvents() {
        return true;
    }

    public void setFullScreenMode(boolean mode) {}

    public void repaint() {
        repaintRequested = true;
    }

    public void repaint(int x, int y, int width, int height) {
        repaintRequested = true;
    }

    public void serviceRepaints() {
        if (!repaintRequested) return;
        repaintRequested = false;
        if (backBitmap != null && displayGraphics != null) {
            displayGraphics.reset(getWidth(), getHeight());
            try {
                paint(displayGraphics);
            } catch (Throwable t) {
                t.printStackTrace();
            }

            // Swap front/back framebuffers
            synchronized (swapLock) {
                Bitmap temp = frontBitmap;
                frontBitmap = backBitmap;
                backBitmap = temp;
                displayBitmap = frontBitmap;
                displayGraphics.setBitmap(backBitmap);
                frameCounter++;
            }
        }
    }

    protected abstract void paint(Graphics g);

    // Standard MIDP-2.0 protected callbacks (matches protected final overrides in GloftHAWX 'g')
    protected void keyPressed(int keyCode) {}
    protected void keyReleased(int keyCode) {}
    protected void keyRepeated(int keyCode) {}

    protected void pointerPressed(int x, int y) {}
    protected void pointerReleased(int x, int y) {}
    protected void pointerDragged(int x, int y) {}

    protected void showNotify() {}
    protected void hideNotify() {}
    protected void sizeChanged(int w, int h) {}

    // Public dispatchers for Android Activity / View
    public void dispatchKeyPressed(int keyCode) {
        keyPressed(keyCode);
    }

    public void dispatchKeyReleased(int keyCode) {
        keyReleased(keyCode);
    }

    public void dispatchPointerPressed(int x, int y) {
        pointerPressed(x, y);
    }

    public void dispatchPointerDragged(int x, int y) {
        pointerDragged(x, y);
    }

    public void dispatchPointerReleased(int x, int y) {
        pointerReleased(x, y);
    }

    public void dispatchShowNotify() {
        showNotify();
    }

    public void dispatchHideNotify() {
        hideNotify();
    }

    public void dispatchSizeChanged(int w, int h) {
        sizeChanged(w, h);
    }

    public int getGameAction(int keyCode) {
        switch (keyCode) {
            case -1:
            case 50: return UP;
            case -2:
            case 56: return DOWN;
            case -3:
            case 52: return LEFT;
            case -4:
            case 54: return RIGHT;
            case -5:
            case 53: return FIRE;
            default: return 0;
        }
    }

    public int getKeyCode(int gameAction) {
        switch (gameAction) {
            case UP: return -1;
            case DOWN: return -2;
            case LEFT: return -3;
            case RIGHT: return -4;
            case FIRE: return -5;
            default: return 0;
        }
    }

    public String getKeyName(int keyCode) {
        return String.valueOf(keyCode);
    }
}
