#import "../../Utils.h"

%hook IGPendingRequestView
- (void)_onApproveButtonTapped {
    void (^runOrig)(void) = ^{
        %orig;
    };
    if ([SCIUtils getBoolPref:@"follow_request_confirm"]) {
        NSLog(@"[SCInsta] Confirm follow request triggered");
        [SCIUtils showConfirmation:runOrig];
    } else {
        runOrig();
    }
}
- (void)_onIgnoreButtonTapped {
    void (^runOrig)(void) = ^{
        %orig;
    };
    if ([SCIUtils getBoolPref:@"follow_request_confirm"]) {
        NSLog(@"[SCInsta] Confirm follow request triggered");
        [SCIUtils showConfirmation:runOrig];
    } else {
        runOrig();
    }
}
%end