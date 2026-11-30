package com.android.systemui.shared.recents;

// NOTE: the numbers here are (transaction code read from the ROM's SystemUI) - 1, because the generated code adds FIRST_CALL_TRANSACTION (1).

import android.graphics.Rect;
import android.os.Bundle;
import android.view.MotionEvent;

/**
 * Samsung One UI 3 (Android 11) version of SystemUI's proxy. Numbers read from the SystemUI.apk of
 * RP1A.200720.012.A022FXXS3BVB1. Samsung's calls are NOT oneway (they return a reply), so they are declared the same way.
 * Only the calls the launcher uses are listed; the others are simply left out (the numbers stay the system's).
 * There is no onBackPressed / notification / taskbar call in this SystemUI.
 */
interface ISystemUiProxy {
    void startScreenPinning(int taskId) = 1;
    void onSplitScreenInvoked() = 5;
    void onOverviewShown(boolean fromHome) = 6;
    void onStatusBarMotionEvent(in MotionEvent event) = 9;
    void onAssistantProgress(float progress) = 12;
    void startAssistant(in Bundle bundle) = 13;
    Bundle monitorGestureInput(String name, int displayId) = 14;
    void notifyAccessibilityButtonClicked(int displayId) = 15;
    void notifyAccessibilityButtonLongClicked() = 16;
    void stopScreenPinning() = 17;
    void onAssistantGestureCompletion(float velocity) = 18;
    void setNavBarButtonAlpha(float alpha, boolean animate) = 19;
    void setBackButtonAlpha(float alpha, boolean animate) = 8;
    void notifySwipeToHomeFinished() = 23;
    void onQuickSwitchToNewTask(int rotation) = 25;
}
