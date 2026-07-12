#import "../../Utils.h"

%hook IGDirectThreadCallButtonsCoordinator
// 426+ dropped the sender arg
- (void)_didTapAudioButton {
    void (^runOrig)(void) = ^{
        %orig;
    };
    if ([SCIUtils getBoolPref:@"voice_call_confirm"]) {
        [SCIUtils showConfirmation:runOrig];
    } else {
        runOrig();
    }
}

- (void)_didTapVideoButton {
    void (^runOrig)(void) = ^{
        %orig;
    };
    if ([SCIUtils getBoolPref:@"video_call_confirm"]) {
        [SCIUtils showConfirmation:runOrig];
    } else {
        runOrig();
    }
}

// Pre-426 signatures
- (void)_didTapAudioButton:(id)arg1 {
    void (^runOrig)(void) = ^{
        %orig;
    };
    if ([SCIUtils getBoolPref:@"voice_call_confirm"]) {
        [SCIUtils showConfirmation:runOrig];
    } else {
        runOrig();
    }
}

- (void)_didTapVideoButton:(id)arg1 {
    void (^runOrig)(void) = ^{
        %orig;
    };
    if ([SCIUtils getBoolPref:@"video_call_confirm"]) {
        [SCIUtils showConfirmation:runOrig];
    } else {
        runOrig();
    }
}
%end