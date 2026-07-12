#import "../../Utils.h"
#import "../../InstagramHeaders.h"

// Follow button on profile page
%hook IGFollowController
- (void)_didPressFollowButton {
    NSInteger status = self.user.followStatus;
    if (status == 2) {
        void (^runOrig)(void) = ^{
            %orig;
        };
        if ([SCIUtils getBoolPref:@"follow_confirm"]) {
            NSLog(@"[SCInsta] Confirm follow triggered");
            [SCIUtils showConfirmation:runOrig];
        } else {
            runOrig();
        }
    } else {
        %orig;
    }
}

// Unfollow from profile action sheet
- (void)_performUnfollow {
    void (^runOrig)(void) = ^{
        %orig;
    };
    if ([SCIUtils getBoolPref:@"unfollow_confirm"]) {
        [SCIUtils showConfirmation:runOrig title:SCILocalized(@"Unfollow?")];
    } else {
        runOrig();
    }
}
%end

// Follow button on discover people page
%hook IGDiscoverPeopleButtonGroupView
- (void)_onFollowButtonTapped:(id)arg1 {
    void (^runOrig)(void) = ^{
        %orig;
    };
    if ([SCIUtils getBoolPref:@"follow_confirm"]) {
        NSLog(@"[SCInsta] Confirm follow triggered");
        [SCIUtils showConfirmation:runOrig];
    } else {
        runOrig();
    }
}
- (void)_onFollowingButtonTapped:(id)arg1 {
    void (^runOrig)(void) = ^{
        %orig;
    };
    if ([SCIUtils getBoolPref:@"follow_confirm"]) {
        NSLog(@"[SCInsta] Confirm follow triggered");
        [SCIUtils showConfirmation:runOrig];
    } else {
        runOrig();
    }
}
%end

// Suggested for you (home feed & profile) follow button
%hook IGHScrollAYMFCell
- (void)_didTapAYMFActionButton {
    void (^runOrig)(void) = ^{
        %orig;
    };
    if ([SCIUtils getBoolPref:@"follow_confirm"]) {
        NSLog(@"[SCInsta] Confirm follow triggered");
        [SCIUtils showConfirmation:runOrig];
    } else {
        runOrig();
    }
}
%end
%hook IGHScrollAYMFActionButton
- (void)_didTapTextActionButton {
    void (^runOrig)(void) = ^{
        %orig;
    };
    if ([SCIUtils getBoolPref:@"follow_confirm"]) {
        NSLog(@"[SCInsta] Confirm follow triggered");
        [SCIUtils showConfirmation:runOrig];
    } else {
        runOrig();
    }
}
%end

// Follow button on reels
%hook IGUnifiedVideoFollowButton
- (void)_hackilyHandleOurOwnButtonTaps:(id)arg1 event:(id)arg2 {
    void (^runOrig)(void) = ^{
        %orig;
    };
    if ([SCIUtils getBoolPref:@"follow_confirm"]) {
        NSLog(@"[SCInsta] Confirm follow triggered");
        [SCIUtils showConfirmation:runOrig];
    } else {
        runOrig();
    }
}
%end

// Follow text on profile (when collapsed into top bar) 
%hook IGProfileViewController
- (void)navigationItemsControllerDidTapHeaderFollowButton:(id)arg1 {
    void (^runOrig)(void) = ^{
        %orig;
    };
    if ([SCIUtils getBoolPref:@"follow_confirm"]) {
        NSLog(@"[SCInsta] Confirm follow triggered");
        [SCIUtils showConfirmation:runOrig];
    } else {
        runOrig();
    }
}
%end

// Follow button on suggested friends (in story section)
%hook IGStorySectionController
- (void)followButtonTapped:(id)arg1 cell:(id)arg2 {
    void (^runOrig)(void) = ^{
        %orig;
    };
    if ([SCIUtils getBoolPref:@"follow_confirm"]) {
        NSLog(@"[SCInsta] Confirm follow triggered");
        [SCIUtils showConfirmation:runOrig];
    } else {
        runOrig();
    }
}
%end

// Follow all button in group chats (3+ members) people view
static void (*orig_listSectionController)(id, SEL, id, id);

static void hooked_listSectionController(id self, SEL _cmd, id arg1, id arg2) {
    if ([SCIUtils getBoolPref:@"follow_confirm"]) {
        [SCIUtils showConfirmation:^{
            orig_listSectionController(self, _cmd, arg1, arg2);
        }];
        return;
    }
    orig_listSectionController(self, _cmd, arg1, arg2);
}

%ctor {
    Class cls = objc_getClass("IGDirectDetailMembersKit.IGDirectThreadDetailsMembersListViewController");
    if (!cls) return;

    MSHookMessageEx(
        cls,
        @selector(listSectionController:didTapHeaderButtonWithViewModel:),
        (IMP)hooked_listSectionController,
        (IMP *)&orig_listSectionController
    );
}
