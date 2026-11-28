package com.android.systemui.shared.recents;

import android.graphics.Rect;
import android.graphics.Region;
import android.os.Bundle;

/**
 * Samsung One UI 3 (Android 11) version of the interface SystemUI calls on the launcher.
 * Transaction numbers were read from the SystemUI.apk of RP1A.200720.012.A022FXXS3BVB1 (all oneway).
 * They differ from AOSP, so this file must NOT be mixed with the AOSP one.
 */
oneway interface IOverviewProxy {
    void onOverviewToggle() = 7;
    void onOverviewShown(boolean triggeredFromAltTab) = 8;
    void onOverviewHidden(boolean triggeredFromAltTab, boolean triggeredFromHomeKey) = 9;
    void onTip(int actionType, int viewType) = 11;
    void onActiveNavBarRegionChanges(in Region activeRegion) = 12;
    void onInitialize(in Bundle params) = 13;
    void onAssistantAvailable(boolean available) = 14;
    void onBackAction(boolean completed, int downX, int downY, boolean isButton, boolean gestureSwipeLeft) = 16;
    void onSystemUiStateChanged(int stateFlags) = 17;
    void onSplitScreenSecondaryBoundsChanged(in Rect bounds, in Rect insets) = 18;
    void notifyPayInfo(boolean isShow, int type) = 19;
    void onQuickScrubStart() = 20;
    void onQuickScrubEnd() = 21;
}
