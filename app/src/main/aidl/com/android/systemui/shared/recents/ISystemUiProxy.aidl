package com.android.systemui.shared.recents;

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
    void startScreenPinning(int taskId) = 2;
    void onSplitScreenInvoked() = 6;
    void onOverviewShown(boolean fromHome) = 7;
    void onStatusBarMotionEvent(in MotionEvent event) = 10;
    void onAssistantProgress(float progress) = 13;
    void startAssistant(in Bundle bundle) = 14;
    Bundle monitorGestureInput(String name, int displayId) = 15;
    void notifyAccessibilityButtonClicked(int displayId) = 16;
    void notifyAccessibilityButtonLongClicked() = 17;
    void stopScreenPinning() = 18;
    void onAssistantGestureCompletion(float velocity) = 19;
    void setNavBarButtonAlpha(float alpha, boolean animate) = 20;
    void setBackButtonAlpha(float alpha, boolean animate) = 9;
    void notifySwipeToHomeFinished() = 24;
    void onQuickSwitchToNewTask(int rotation) = 26;
}
