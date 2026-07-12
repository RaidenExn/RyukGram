#import "../../Utils.h"

%hook IGCommentComposer.IGCommentComposerController
- (void)onSendButtonTap {
    void (^runOrig)(void) = ^{
        %orig;
    };
    if ([SCIUtils getBoolPref:@"post_comment_confirm"]) {
        NSLog(@"[SCInsta] Confirm post comment triggered");
        [SCIUtils showConfirmation:runOrig];
    } else {
        runOrig();
    }
}
%end