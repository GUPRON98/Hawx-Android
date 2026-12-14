package com.gameloft.hawx;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.content.pm.ActivityInfo;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.os.Build;
import android.os.Bundle;
import android.os.Vibrator;
import android.util.Log;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.SurfaceHolder;
import android.view.SurfaceView;
import android.view.View;
import android.view.Window;
import android.view.WindowManager;
import android.widget.Toast;

import java.io.File;
import javax.microedition.lcdui.ResourceLoader;
import javax.microedition.media.PlayerImpl;
import javax.microedition.midlet.MIDlet;

public class MainActivity extends Activity {
    private static final String TAG = "HAWX";
    private static final String PREFS_NAME = "HAWX_PREFS";

    private GameView gameView;
    private MIDlet midlet;

    // Display Mode: 1 = Fullscreen Stretch (Default), 0 = Fit Aspect Centered (480x800)
    private int displayMode = 1;
    // Audio Mute
    private boolean audioMuted = false;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);

        SharedPreferences sp = getSharedPreferences(PREFS_NAME, MODE_PRIVATE);
        displayMode = sp.getInt("display_mode", 1);
        audioMuted = sp.getBoolean("audio_muted", false);
        PlayerImpl.setGlobalMuted(audioMuted);

        // H.A.W.X X1i (480x800) requires Portrait mode
        setRequestedOrientation(ActivityInfo.SCREEN_ORIENTATION_PORTRAIT);

        requestWindowFeature(Window.FEATURE_NO_TITLE);
        getWindow().setFlags(WindowManager.LayoutParams.FLAG_FULLSCREEN,
                WindowManager.LayoutParams.FLAG_FULLSCREEN);
        getWindow().addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
            getWindow().getAttributes().layoutInDisplayCutoutMode =
                    WindowManager.LayoutParams.LAYOUT_IN_DISPLAY_CUTOUT_MODE_SHORT_EDGES;
        }

        ResourceLoader.appContext = getApplicationContext();
        System.setProperty("microedition.locale", "en");
        System.setProperty("microedition.platform", "SonyEricssonX1i");

        // Cleanup corrupted 0-byte RMS files if any
        try {
            File rmsDir = new File(getFilesDir(), "rms");
            if (rmsDir.exists()) {
                File[] stores = rmsDir.listFiles();
                if (stores != null) {
                    for (File store : stores) {
                        File rec1 = new File(store, "1.rec");
                        if (rec1.exists() && rec1.length() == 0) {
                            rec1.delete();
                        }
                    }
                }
            }
        } catch (Throwable ignored) {}

        MIDlet.onDestroyCallback = new Runnable() {
            @Override
            public void run() {
                runOnUiThread(new Runnable() {
                    @Override
                    public void run() {
                        finish();
                    }
                });
            }
        };

        gameView = new GameView(this);
        setContentView(gameView);

        // Launch GloftHAWX MIDlet in background thread
        new Thread(new Runnable() {
            @Override
            public void run() {
                try {
                    Thread.sleep(150);
                    Log.i(TAG, "Starting GloftHAWX MIDlet...");
                    Class<?> midletClass = Class.forName("GloftHAWX");
                    midlet = (MIDlet) midletClass.getDeclaredConstructor().newInstance();
                    java.lang.reflect.Method startAppMethod = midletClass.getMethod("startApp");
                    startAppMethod.setAccessible(true);
                    startAppMethod.invoke(midlet);
                    Log.i(TAG, "GloftHAWX MIDlet started successfully!");
                } catch (Throwable t) {
                    Log.e(TAG, "Error starting GloftHAWX MIDlet", t);
                }
            }
        }, "HawxBootstrapThread").start();
    }

    @Override
    protected void onResume() {
        super.onResume();
        hideSystemUI();
        PlayerImpl.resumeActive();
        javax.microedition.lcdui.Canvas c = javax.microedition.lcdui.Canvas.currentInstance;
        if (c != null) {
            try {
                c.dispatchShowNotify();
            } catch (Throwable ignored) {}
        }
    }

    @Override
    protected void onPause() {
        super.onPause();
        PlayerImpl.pauseActive();
        javax.microedition.lcdui.Canvas c = javax.microedition.lcdui.Canvas.currentInstance;
        if (c != null) {
            try {
                c.dispatchHideNotify();
            } catch (Throwable ignored) {}
        }
    }

    private void hideSystemUI() {
        View decorView = getWindow().getDecorView();
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.KITKAT) {
            decorView.setSystemUiVisibility(
                    View.SYSTEM_UI_FLAG_LAYOUT_STABLE
                            | View.SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION
                            | View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN
                            | View.SYSTEM_UI_FLAG_HIDE_NAVIGATION
                            | View.SYSTEM_UI_FLAG_FULLSCREEN
                            | View.SYSTEM_UI_FLAG_IMMERSIVE_STICKY);
        }
    }

    @Override
    protected void onDestroy() {
        super.onDestroy();
        MIDlet.onDestroyCallback = null;
        PlayerImpl.pauseActive();
        if (midlet != null) {
            try {
                java.lang.reflect.Method m = midlet.getClass().getMethod("destroyApp", boolean.class);
                m.setAccessible(true);
                m.invoke(midlet, true);
            } catch (Throwable ignored) {}
        }
    }

    @Override
    public void onBackPressed() {
        showMenuDialog();
    }

    public void showMenuDialog() {
        runOnUiThread(new Runnable() {
            @Override
            public void run() {
                String[] options = new String[]{
                        "⚡ Buka Menu Cheat H.A.W.X",
                        "📐 Mode Tampilan: " + (displayMode == 1 ? "Layar Penuh (Stretch)" : "Aspek Asli (480x800)"),
                        "🔊 Audio Game: " + (audioMuted ? "Mati (Muted)" : "Aktif"),
                        "↩️ Tombol Softkey Kiri (OK/Menu)",
                        "↪️ Tombol Softkey Kanan (Kembali/Pause)",
                        "🚪 Keluar H.A.W.X"
                };

                AlertDialog.Builder builder = new AlertDialog.Builder(MainActivity.this, AlertDialog.THEME_DEVICE_DEFAULT_DARK);
                builder.setTitle("✈️ PENGATURAN H.A.W.X");
                builder.setItems(options, new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        switch (which) {
                            case 0:
                                showCheatDialog();
                                return;
                            case 1:
                                displayMode = (displayMode + 1) % 2;
                                getSharedPreferences(PREFS_NAME, MODE_PRIVATE).edit()
                                        .putInt("display_mode", displayMode).apply();
                                if (gameView != null) {
                                    gameView.setDisplayMode(displayMode);
                                }
                                Toast.makeText(MainActivity.this,
                                        displayMode == 1 ? "Layar Penuh (Stretch)" : "Aspek Asli (480x800)",
                                        Toast.LENGTH_SHORT).show();
                                break;
                            case 2:
                                audioMuted = !audioMuted;
                                PlayerImpl.setGlobalMuted(audioMuted);
                                getSharedPreferences(PREFS_NAME, MODE_PRIVATE).edit()
                                        .putBoolean("audio_muted", audioMuted).apply();
                                Toast.makeText(MainActivity.this,
                                        audioMuted ? "Audio Dimatikan" : "Audio Diaktifkan",
                                        Toast.LENGTH_SHORT).show();
                                break;
                            case 3:
                                tapKey(-6);
                                break;
                            case 4:
                                tapKey(-7);
                                break;
                            case 5:
                                finish();
                                break;
                        }
                        hideSystemUI();
                    }
                });
                builder.setNegativeButton("Kembali", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        dialog.dismiss();
                        hideSystemUI();
                    }
                });
                builder.show();
            }
        });
    }

    private boolean isGodModeActive() {
        try {
            Class<?> dClass = Class.forName("d");
            java.lang.reflect.Field pField = dClass.getDeclaredField("p");
            pField.setAccessible(true);
            return pField.getBoolean(null);
        } catch (Throwable ignored) {
            return false;
        }
    }

    private boolean isCheatBitSet(int bit) {
        try {
            Class<?> gClass = Class.forName("g");
            java.lang.reflect.Field bhField = gClass.getDeclaredField("bh");
            bhField.setAccessible(true);
            int bh = bhField.getInt(null);
            return (bh & (1 << bit)) != 0;
        } catch (Throwable ignored) {
            return false;
        }
    }

    public void showCheatDialog() {
        runOnUiThread(new Runnable() {
            @Override
            public void run() {
                boolean godOn = isGodModeActive();
                boolean turboOn = isCheatBitSet(5);
                boolean fpsOn = isCheatBitSet(6);

                String[] cheats = new String[]{
                        "🛡️ God Mode / Kebal: " + (godOn ? "AKTIF ✅" : "MATI ❌"),
                        "🚀 Upgrade Senjata (+1 Level)",
                        "🔥 Full Special / Overdrive",
                        "⚡ Turbo Speed 5x: " + (turboOn ? "AKTIF ✅" : "MATI ❌"),
                        "🔓 Buka Semua Misi (Unlock All Levels)",
                        "🏆 Menang Misi Instan (Win Mission)",
                        "📊 Tampilkan FPS HUD: " + (fpsOn ? "AKTIF ✅" : "MATI ❌")
                };

                AlertDialog.Builder builder = new AlertDialog.Builder(MainActivity.this, AlertDialog.THEME_DEVICE_DEFAULT_DARK);
                builder.setTitle("⚡ MENU CHEAT H.A.W.X");
                builder.setItems(cheats, new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        switch (which) {
                            case 0:
                                triggerCheatBit(1, godOn ? "🛡️ God Mode DIMATIKAN" : "🛡️ God Mode / Kebal AKTIF!");
                                break;
                            case 1:
                                triggerCheatBit(3, "🚀 Senjata Di-upgrade +1 Level!");
                                break;
                            case 2:
                                triggerCheatBit(9, "🔥 Special / Overdrive Penuh (100%)!");
                                break;
                            case 3:
                                triggerCheatBit(5, turboOn ? "⚡ Turbo Speed 5x DIMATIKAN" : "⚡ Turbo Speed 5x AKTIF!");
                                break;
                            case 4:
                                triggerCheatBit(0, "🔓 Semua Misi H.A.W.X Terbuka!");
                                break;
                            case 5:
                                triggerCheatBit(2, "🏆 Misi Selesai Instan!");
                                break;
                            case 6:
                                triggerCheatBit(6, fpsOn ? "📊 FPS HUD Disembunyikan" : "📊 FPS HUD Ditampilkan!");
                                break;
                        }
                        hideSystemUI();
                    }
                });
                builder.setNegativeButton("Tutup", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        dialog.dismiss();
                        hideSystemUI();
                    }
                });
                builder.show();
            }
        });
    }

    private void triggerCheatBit(final int bit, final String message) {
        new Thread(new Runnable() {
            @Override
            public void run() {
                try {
                    Class<?> gClass = Class.forName("g");
                    java.lang.reflect.Field bhField = gClass.getDeclaredField("bh");
                    bhField.setAccessible(true);
                    int cur = bhField.getInt(null);
                    bhField.setInt(null, cur ^ (1 << bit));
                    runOnUiThread(new Runnable() {
                        @Override
                        public void run() {
                            Toast.makeText(MainActivity.this, message, Toast.LENGTH_SHORT).show();
                        }
                    });
                } catch (Throwable t) {
                    Log.e(TAG, "Error toggling cheat bit " + bit, t);
                    runOnUiThread(new Runnable() {
                        @Override
                        public void run() {
                            Toast.makeText(MainActivity.this, "Gagal aktivasi cheat: " + t.getMessage(), Toast.LENGTH_SHORT).show();
                        }
                    });
                }
            }
        }).start();
    }

    private void tapKey(final int j2meKey) {
        new Thread(new Runnable() {
            @Override
            public void run() {
                javax.microedition.lcdui.Canvas c = javax.microedition.lcdui.Canvas.currentInstance;
                if (c != null) {
                    try {
                        c.dispatchKeyPressed(j2meKey);
                        Thread.sleep(60);
                        c.dispatchKeyReleased(j2meKey);
                    } catch (Throwable ignored) {}
                }
            }
        }).start();
    }

    @Override
    public boolean onKeyDown(int keyCode, KeyEvent event) {
        if (keyCode == KeyEvent.KEYCODE_BACK) {
            showMenuDialog();
            return true;
        }
        int j2meKey = translateKeyCode(keyCode);
        if (j2meKey != 0) {
            sendKeyToGame(j2meKey, true);
            return true;
        }
        return super.onKeyDown(keyCode, event);
    }

    @Override
    public boolean onKeyUp(int keyCode, KeyEvent event) {
        int j2meKey = translateKeyCode(keyCode);
        if (j2meKey != 0) {
            sendKeyToGame(j2meKey, false);
            return true;
        }
        return super.onKeyUp(keyCode, event);
    }

    private int translateKeyCode(int androidKey) {
        switch (androidKey) {
            case KeyEvent.KEYCODE_DPAD_UP:
            case KeyEvent.KEYCODE_W:
                return -1; // UP
            case KeyEvent.KEYCODE_DPAD_DOWN:
            case KeyEvent.KEYCODE_S:
                return -2; // DOWN
            case KeyEvent.KEYCODE_DPAD_LEFT:
            case KeyEvent.KEYCODE_A:
                return -3; // LEFT
            case KeyEvent.KEYCODE_DPAD_RIGHT:
            case KeyEvent.KEYCODE_D:
                return -4; // RIGHT
            case KeyEvent.KEYCODE_DPAD_CENTER:
            case KeyEvent.KEYCODE_ENTER:
            case KeyEvent.KEYCODE_SPACE:
            case KeyEvent.KEYCODE_BUTTON_A:
                return -5; // FIRE / SELECT
            case KeyEvent.KEYCODE_Q:
            case KeyEvent.KEYCODE_MENU:
            case KeyEvent.KEYCODE_BUTTON_X:
                return -6; // LSK
            case KeyEvent.KEYCODE_E:
            case KeyEvent.KEYCODE_ESCAPE:
            case KeyEvent.KEYCODE_BUTTON_B:
                return -7; // RSK
            case KeyEvent.KEYCODE_0: return 48;
            case KeyEvent.KEYCODE_1: return 49;
            case KeyEvent.KEYCODE_2: return 50;
            case KeyEvent.KEYCODE_3: return 51;
            case KeyEvent.KEYCODE_4: return 52;
            case KeyEvent.KEYCODE_5: return 53;
            case KeyEvent.KEYCODE_6: return 54;
            case KeyEvent.KEYCODE_7: return 55;
            case KeyEvent.KEYCODE_8: return 56;
            case KeyEvent.KEYCODE_9: return 57;
            case KeyEvent.KEYCODE_STAR: return 42;
            case KeyEvent.KEYCODE_POUND: return 35;
            default: return 0;
        }
    }

    public void sendKeyToGame(final int keyCode, final boolean isDown) {
        final javax.microedition.lcdui.Canvas c = javax.microedition.lcdui.Canvas.currentInstance;
        if (c != null) {
            new Thread(new Runnable() {
                @Override
                public void run() {
                    try {
                        if (isDown) {
                            c.dispatchKeyPressed(keyCode);
                        } else {
                            c.dispatchKeyReleased(keyCode);
                        }
                    } catch (Throwable t) {
                        Log.e(TAG, "Error dispatching key " + keyCode, t);
                    }
                }
            }).start();
        }
    }

    // =========================================================================
    // GameView: Native WVGA 480x800 Canvas + Tactical HUD Floating OPSI Button
    // =========================================================================
    public static class GameView extends SurfaceView implements SurfaceHolder.Callback, Runnable {
        private final MainActivity activity;
        private final SurfaceHolder holder;
        private Thread renderThread;
        private volatile boolean running = false;
        private Vibrator vibrator;

        private final Matrix drawMatrix = new Matrix();
        private final RectF rectGame = new RectF();

        private int displayMode = 1;
        private int gameTouchPointerId = -1;

        // Floating Buttons: CHEAT (Top-Left) & OPSI (Top-Right)
        private final RectF rectCheatBtn = new RectF();
        private final RectF rectSettingBtn = new RectF();
        private final RectF innerRect = new RectF();
        private final RectF shineRect = new RectF();

        // Aviation Tactical HUD Paints
        private Paint blackPaint;
        private Paint bitmapPaint;
        private Paint cheatBgPaint;
        private Paint cheatBorderPaint;
        private Paint settingBgPaint;
        private Paint outerBorderPaint;
        private Paint innerBorderPaint;
        private Paint shinePaint;
        private Paint textPaint;

        private boolean cheatPressed = false;
        private boolean settingPressed = false;

        public GameView(MainActivity activity) {
            super(activity);
            this.activity = activity;
            this.holder = getHolder();
            this.holder.addCallback(this);

            SharedPreferences sp = activity.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE);
            this.displayMode = sp.getInt("display_mode", 1);

            try {
                this.vibrator = (Vibrator) activity.getSystemService(Context.VIBRATOR_SERVICE);
            } catch (Throwable ignored) {}

            initPaints();
        }

        private void initPaints() {
            blackPaint = new Paint();
            blackPaint.setColor(Color.BLACK);
            blackPaint.setStyle(Paint.Style.FILL);

            bitmapPaint = new Paint();
            bitmapPaint.setFilterBitmap(true);
            bitmapPaint.setDither(true);

            cheatBgPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
            cheatBgPaint.setStyle(Paint.Style.FILL);

            cheatBorderPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
            cheatBorderPaint.setStyle(Paint.Style.STROKE);
            cheatBorderPaint.setColor(0xDDF59E0B); // Tactical Amber HUD
            cheatBorderPaint.setStrokeWidth(2.0f);

            settingBgPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
            settingBgPaint.setStyle(Paint.Style.FILL);

            outerBorderPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
            outerBorderPaint.setStyle(Paint.Style.STROKE);
            outerBorderPaint.setColor(0xCC38BDF8); // Tactical Cyan HUD
            outerBorderPaint.setStrokeWidth(2.0f);

            innerBorderPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
            innerBorderPaint.setStyle(Paint.Style.STROKE);
            innerBorderPaint.setColor(0x557DD3FC);
            innerBorderPaint.setStrokeWidth(1.0f);

            shinePaint = new Paint(Paint.ANTI_ALIAS_FLAG);
            shinePaint.setStyle(Paint.Style.FILL);
            shinePaint.setColor(0x22FFFFFF);

            textPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
            textPaint.setColor(0xFFE0F2FE);
            textPaint.setTextSize(12f * getResources().getDisplayMetrics().density);
            textPaint.setTypeface(Typeface.create(Typeface.MONOSPACE, Typeface.BOLD));
            textPaint.setTextAlign(Paint.Align.CENTER);
            textPaint.setShadowLayer(2f, 1f, 1f, 0xCC000000);
        }

        public void setDisplayMode(int mode) {
            this.displayMode = mode;
            updateGameLayout(getWidth(), getHeight());
        }

        @Override
        public void surfaceCreated(SurfaceHolder holder) {
            running = true;
            renderThread = new Thread(this, "HawxRenderThread");
            renderThread.start();
        }

        @Override
        public void surfaceChanged(SurfaceHolder holder, int format, int width, int height) {
            updateGameLayout(width, height);
        }

        @Override
        public void surfaceDestroyed(SurfaceHolder holder) {
            running = false;
            if (renderThread != null) {
                try {
                    renderThread.join(500);
                } catch (InterruptedException ignored) {}
                renderThread = null;
            }
        }

        private void updateGameLayout(int w, int h) {
            if (w <= 0 || h <= 0) return;

            final float baseW = 480f;
            final float baseH = 800f;

            if (displayMode == 1) {
                float sx = (float) w / baseW;
                float sy = (float) h / baseH;
                drawMatrix.setScale(sx, sy);
                rectGame.set(0, 0, w, h);
            } else {
                float scale = Math.min((float) w / baseW, (float) h / baseH);
                float dw = baseW * scale;
                float dh = baseH * scale;
                float dx = (w - dw) / 2f;
                float dy = (h - dh) / 2f;
                drawMatrix.setScale(scale, scale);
                drawMatrix.postTranslate(dx, dy);
                rectGame.set(dx, dy, dx + dw, dy + dh);
            }

            // Compact Tactical CHEAT (Top-Left) & OPSI (Top-Right) Buttons
            float density = getResources().getDisplayMetrics().density;
            float btnW = 84f * density;
            float btnH = 30f * density;
            float marginX = 12f * density;
            float marginY = 26f * density;

            rectCheatBtn.set(marginX, marginY, marginX + btnW, marginY + btnH);
            rectSettingBtn.set(w - btnW - marginX, marginY, w - marginX, marginY + btnH);

            cheatBgPaint.setShader(new LinearGradient(
                    rectCheatBtn.left, rectCheatBtn.top,
                    rectCheatBtn.left, rectCheatBtn.bottom,
                    0xBB78350F, 0xCC451A03,
                    Shader.TileMode.CLAMP));

            settingBgPaint.setShader(new LinearGradient(
                    rectSettingBtn.left, rectSettingBtn.top,
                    rectSettingBtn.left, rectSettingBtn.bottom,
                    0xAA0F172A, 0xCC020617,
                    Shader.TileMode.CLAMP));
        }

        @Override
        public void run() {
            while (running) {
                Canvas c = null;
                try {
                    c = holder.lockCanvas();
                    if (c != null) {
                        c.drawRect(0, 0, getWidth(), getHeight(), blackPaint);

                        Bitmap bm = javax.microedition.lcdui.Canvas.displayBitmap;
                        if (bm != null) {
                            synchronized (javax.microedition.lcdui.Canvas.swapLock) {
                                c.drawBitmap(bm, drawMatrix, bitmapPaint);
                            }
                        }

                        drawHudButton(c);
                    }
                } catch (Throwable t) {
                    Log.e(TAG, "Render loop error", t);
                } finally {
                    if (c != null) {
                        try {
                            holder.unlockCanvasAndPost(c);
                        } catch (Throwable ignored) {}
                    }
                }

                try {
                    Thread.sleep(16);
                } catch (InterruptedException ignored) {}
            }
        }

        private void drawHudButton(Canvas c) {
            drawPlaque(c, rectCheatBtn, "⚡ CHEAT", cheatBgPaint, cheatBorderPaint, cheatPressed);
            drawPlaque(c, rectSettingBtn, "⚙ OPSI", settingBgPaint, outerBorderPaint, settingPressed);
        }

        private void drawPlaque(Canvas c, RectF rect, String label, Paint bgPaint, Paint borderPaint, boolean pressed) {
            float r = 6f;
            c.drawRoundRect(rect, r, r, bgPaint);

            if (pressed) {
                shineRect.set(rect);
                shinePaint.setColor(0x4438BDF8);
                c.drawRoundRect(shineRect, r, r, shinePaint);
                shinePaint.setColor(0x22FFFFFF);
            } else {
                shineRect.set(rect.left + 2f, rect.top + 2f,
                        rect.right - 2f, rect.centerY() - 1f);
                c.drawRoundRect(shineRect, r - 2f, r - 2f, shinePaint);
            }

            innerRect.set(rect.left + 2f, rect.top + 2f,
                    rect.right - 2f, rect.bottom - 2f);
            c.drawRoundRect(innerRect, r - 1f, r - 1f, innerBorderPaint);
            c.drawRoundRect(rect, r, r, borderPaint);

            float ty = rect.centerY() - ((textPaint.descent() + textPaint.ascent()) / 2f);
            c.drawText(label, rect.centerX(), ty, textPaint);
        }

        private void vibrate(int ms) {
            if (vibrator != null) {
                try {
                    vibrator.vibrate(ms);
                } catch (Throwable ignored) {}
            }
        }

        @Override
        public boolean onTouchEvent(MotionEvent event) {
            int action = event.getActionMasked();
            int pointerIndex = event.getActionIndex();
            int pointerId = event.getPointerId(pointerIndex);
            float tx = event.getX(pointerIndex);
            float ty = event.getY(pointerIndex);

            boolean inCheat = (tx >= rectCheatBtn.left - 10f && tx <= rectCheatBtn.right + 10f &&
                               ty >= rectCheatBtn.top - 10f && ty <= rectCheatBtn.bottom + 10f);
            boolean inSetting = (tx >= rectSettingBtn.left - 10f && tx <= rectSettingBtn.right + 10f &&
                                 ty >= rectSettingBtn.top - 10f && ty <= rectSettingBtn.bottom + 10f);

            if (inCheat) {
                if (action == MotionEvent.ACTION_DOWN || action == MotionEvent.ACTION_POINTER_DOWN) {
                    cheatPressed = true;
                    vibrate(15);
                    activity.showCheatDialog();
                } else if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_POINTER_UP || action == MotionEvent.ACTION_CANCEL) {
                    cheatPressed = false;
                }
                return true;
            } else if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) {
                cheatPressed = false;
            }

            if (inSetting) {
                if (action == MotionEvent.ACTION_DOWN || action == MotionEvent.ACTION_POINTER_DOWN) {
                    settingPressed = true;
                    vibrate(15);
                    activity.showMenuDialog();
                } else if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_POINTER_UP || action == MotionEvent.ACTION_CANCEL) {
                    settingPressed = false;
                }
                return true;
            } else if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) {
                settingPressed = false;
            }

            // Direct 1:1 native touch passthrough to 480x800 Canvas
            javax.microedition.lcdui.Canvas c = javax.microedition.lcdui.Canvas.currentInstance;
            if (c != null && rectGame.width() > 0 && rectGame.height() > 0) {
                if (action == MotionEvent.ACTION_DOWN || action == MotionEvent.ACTION_POINTER_DOWN) {
                    if (rectGame.contains(tx, ty)) {
                        gameTouchPointerId = pointerId;
                        int gx = mapX(tx);
                        int gy = mapY(ty);
                        c.dispatchPointerPressed(gx, gy);
                    }
                } else if (action == MotionEvent.ACTION_MOVE) {
                    if (gameTouchPointerId != -1) {
                        int idx = event.findPointerIndex(gameTouchPointerId);
                        if (idx >= 0) {
                            int gx = mapX(event.getX(idx));
                            int gy = mapY(event.getY(idx));
                            c.dispatchPointerDragged(gx, gy);
                        }
                    }
                } else if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_POINTER_UP) {
                    if (pointerId == gameTouchPointerId || action == MotionEvent.ACTION_UP) {
                        gameTouchPointerId = -1;
                        int gx = mapX(tx);
                        int gy = mapY(ty);
                        c.dispatchPointerReleased(gx, gy);
                    }
                } else if (action == MotionEvent.ACTION_CANCEL) {
                    gameTouchPointerId = -1;
                    c.dispatchPointerReleased(0, 0);
                }
            }

            return true;
        }

        private int mapX(float tx) {
            float rx = (tx - rectGame.left) * 480f / rectGame.width();
            return Math.max(0, Math.min(479, (int) rx));
        }

        private int mapY(float ty) {
            float ry = (ty - rectGame.top) * 800f / rectGame.height();
            return Math.max(0, Math.min(799, (int) ry));
        }
    }
}
