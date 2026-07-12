#import "../../Utils.h"

%hook IGDirectDisappearingModeSwipeHandler
- (void)handleBottomSwipeableScrollUpdate {
    if ([SCIUtils getBoolPref:@"disable_disappearing_mode_swipe"]) return;
    void (^runOrig)(void) = ^{
        %orig;
    };
    if ([SCIUtils getBoolPref:@"shh_mode_confirm"]) {
        [SCIUtils showConfirmation:runOrig];
    } else {
        runOrig();
    }
}
- (id)getSwipeableScrollHintTextInfo {
    if ([SCIUtils getBoolPref:@"disable_disappearing_mode_swipe"]) return nil;
    return %orig;
}
%end

%hook IGDirectThreadViewController
- (void)messageListViewControllerDidToggleShhMode:(id)arg1 {
    void (^runOrig)(void) = ^{
        %orig;
    };
    if ([SCIUtils getBoolPref:@"shh_mode_confirm"]) {
        [SCIUtils showConfirmation:runOrig];
    } else {
        runOrig();
    }
}

- (void)messageListViewControllerDidReplayInShhMode:(id)arg1 {
    void (^runOrig)(void) = ^{
        %orig;
    };
    if ([SCIUtils getBoolPref:@"shh_mode_confirm"]) {
        [SCIUtils showConfirmation:runOrig];
    } else {
        runOrig();
    }
}
%end
