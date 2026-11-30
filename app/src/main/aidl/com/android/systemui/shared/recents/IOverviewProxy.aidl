package com.android.systemui.shared.recents;

// NOTE: the numbers here are (transaction code read from the ROM's SystemUI) - 1, because the generated code adds FIRST_CALL_TRANSACTION (1).

import android.graphics.Rect;
import android.graphics.Region;
import android.os.Bundle;

/**
 * Samsung One UI 3 (Android 11) version of the interface SystemUI calls on the launcher.
 * Transaction numbers were read from the SystemUI.apk of RP1A.200720.012.A022FXXS3BVB1 (all oneway).
 * They differ from AOSP, so this file must NOT be mixed with the AOSP one.
 */
oneway interface IOverviewProxy {
    void onOverviewToggle() = 6;
    void onOverviewShown(boolean triggeredFromAltTab) = 7;
    void onOverviewHidden(boolean triggeredFromAltTab, boolean triggeredFromHomeKey) = 8;
    void onTip(int actionType, int viewType) = 10;
    void onActiveNavBarRegionChanges(in Region activeRegion) = 11;
    void onInitialize(in Bundle params) = 12;
    void onAssistantAvailable(boolean available) = 13;
    void onBackAction(boolean completed, int downX, int downY, boolean isButton, boolean gestureSwipeLeft) = 15;
    void onSystemUiStateChanged(int stateFlags) = 16;
    void onSplitScreenSecondaryBoundsChanged(in Rect bounds, in Rect insets) = 17;
    void notifyPayInfo(boolean isShow, int type) = 18;
    void onQuickScrubStart() = 19;
    void onQuickScrubEnd() = 20;
}
