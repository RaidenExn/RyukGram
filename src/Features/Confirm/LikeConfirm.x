#import "../../Utils.h"
#import <objc/runtime.h>
#import <objc/message.h>
#import <substrate.h>

// Reels like tap goes through a Swift class method on
// IGSundialViewerLikeButtonActionHandler since IG 426.
typedef void (*SciHandleTapFn)(Class, SEL, id, id, BOOL);
typedef void (*SciHandleTapCompFn)(Class, SEL, id, id, BOOL, id);
static SciHandleTapFn orig_sciHandleTap = NULL;
static SciHandleTapCompFn orig_sciHandleTapComp = NULL;

static void new_sciHandleTap(Class cls, SEL _cmd, id ctx, id btn, BOOL anim) {
    if (![SCIUtils getBoolPref:@"like_confirm_reels"]) {
        orig_sciHandleTap(cls, _cmd, ctx, btn, anim);
        return;
    }
    __strong id sCtx = ctx;
    __strong id sBtn = btn;
    [SCIUtils showConfirmation:^{
        @try { orig_sciHandleTap(cls, _cmd, sCtx, sBtn, anim); }
        @catch (__unused id e) {}
    }];
}

// Copy the completion block — it's a stack block and won't survive the alert.
static void new_sciHandleTapComp(Class cls, SEL _cmd, id ctx, id btn, BOOL anim, id comp) {
    if (![SCIUtils getBoolPref:@"like_confirm_reels"]) {
        orig_sciHandleTapComp(cls, _cmd, ctx, btn, anim, comp);
        return;
    }
    __strong id sCtx = ctx;
    __strong id sBtn = btn;
    id sComp = comp ? [comp copy] : nil;
    [SCIUtils showConfirmation:^{
        @try { orig_sciHandleTapComp(cls, _cmd, sCtx, sBtn, anim, sComp); }
        @catch (__unused id e) {}
    }];
}

__attribute__((constructor)) static void _sciHookReelsLikeHandler(void) {
    Class c = NSClassFromString(@"_TtC30IGSundialOverlayActionHandlers38IGSundialViewerLikeButtonActionHandler");
    if (!c) return;
    Class meta = object_getClass(c);
    SEL s1 = NSSelectorFromString(@"handleTapWithActionContext:likeButton:willPlayRingsCustomLikeAnimation:");
    SEL s2 = NSSelectorFromString(@"handleTapWithActionContext:likeButton:willPlayRingsCustomLikeAnimation:completion:");
    if (class_getClassMethod(c, s1))
        MSHookMessageEx(meta, s1, (IMP)new_sciHandleTap, (IMP *)&orig_sciHandleTap);
    if (class_getClassMethod(c, s2))
        MSHookMessageEx(meta, s2, (IMP)new_sciHandleTapComp, (IMP *)&orig_sciHandleTapComp);
}

// Liking posts
%hook IGUFIButtonBarView
- (void)_onLikeButtonPressed:(id)arg1 {
    void (^runOrig)(void) = ^{
        %orig;
    };
    if ([SCIUtils getBoolPref:@"like_confirm"]) {
        [SCIUtils showConfirmation:runOrig];
    } else {
        runOrig();
    }
}
- (void)_onLikeButtonPressed {
    void (^runOrig)(void) = ^{
        %orig;
    };
    if ([SCIUtils getBoolPref:@"like_confirm"]) {
        [SCIUtils showConfirmation:runOrig];
    } else {
        runOrig();
    }
}
%end

%hook IGFeedPhotoView
- (void)_onDoubleTap:(id)arg1 {
    void (^runOrig)(void) = ^{
        %orig;
    };
    if ([SCIUtils getBoolPref:@"like_confirm"]) {
        [SCIUtils showConfirmation:runOrig];
    } else {
        runOrig();
    }
}
- (void)_onDoubleTap {
    void (^runOrig)(void) = ^{
        %orig;
    };
    if ([SCIUtils getBoolPref:@"like_confirm"]) {
        [SCIUtils showConfirmation:runOrig];
    } else {
        runOrig();
    }
}
%end

%hook IGVideoPlayerOverlayContainerView
- (void)_handleDoubleTapGesture:(id)arg1 {
    void (^runOrig)(void) = ^{
        %orig;
    };
    if ([SCIUtils getBoolPref:@"like_confirm"]) {
        [SCIUtils showConfirmation:runOrig];
    } else {
        runOrig();
    }
}
%end

// Liking reels
%hook IGSundialViewerVideoCell
- (void)controlsOverlayControllerDidTapLikeButton:(id)arg1 {
    void (^runOrig)(void) = ^{
        %orig;
    };
    if ([SCIUtils getBoolPref:@"like_confirm_reels"]) {
        [SCIUtils showConfirmation:runOrig];
    } else {
        runOrig();
    }
}
- (void)gestureController:(id)arg1 didObserveDoubleTap:(id)arg2 {
    void (^runOrig)(void) = ^{
        %orig;
    };
    if ([SCIUtils getBoolPref:@"like_confirm_reels"]) {
        [SCIUtils showConfirmation:runOrig];
    } else {
        runOrig();
    }
}
%end

%hook IGSundialViewerPhotoCell
- (void)controlsOverlayControllerDidTapLikeButton:(id)arg1 {
    void (^runOrig)(void) = ^{
        %orig;
    };
    if ([SCIUtils getBoolPref:@"like_confirm_reels"]) {
        [SCIUtils showConfirmation:runOrig];
    } else {
        runOrig();
    }
}
- (void)gestureController:(id)arg1 didObserveDoubleTap:(id)arg2 {
    void (^runOrig)(void) = ^{
        %orig;
    };
    if ([SCIUtils getBoolPref:@"like_confirm_reels"]) {
        [SCIUtils showConfirmation:runOrig];
    } else {
        runOrig();
    }
}
- (void)swift_photoCell:(id)arg1 didObserveDoubleTapWithLocationInfo:(id)arg2 gestureRecognizer:(id)arg3 {
    void (^runOrig)(void) = ^{
        %orig;
    };
    if ([SCIUtils getBoolPref:@"like_confirm_reels"]) {
        [SCIUtils showConfirmation:runOrig];
    } else {
        runOrig();
    }
}
%end

%hook IGSundialViewerCarouselCell
- (void)controlsOverlayControllerDidTapLikeButton:(id)arg1 {
    void (^runOrig)(void) = ^{
        %orig;
    };
    if ([SCIUtils getBoolPref:@"like_confirm_reels"]) {
        [SCIUtils showConfirmation:runOrig];
    } else {
        runOrig();
    }
}
- (void)gestureController:(id)arg1 didObserveDoubleTap:(id)arg2 {
    void (^runOrig)(void) = ^{
        %orig;
    };
    if ([SCIUtils getBoolPref:@"like_confirm_reels"]) {
        [SCIUtils showConfirmation:runOrig];
    } else {
        runOrig();
    }
}
- (void)carouselCell:(id)arg1 didObserveDoubleTapWithLocationInfo:(id)arg2 gestureRecognizer:(id)arg3 {
    void (^runOrig)(void) = ^{
        %orig;
    };
    if ([SCIUtils getBoolPref:@"like_confirm_reels"]) {
        [SCIUtils showConfirmation:runOrig];
    } else {
        runOrig();
    }
}
%end

// Liking comments
%hook IGCommentCellController
- (void)commentCell:(id)arg1 didTapLikeButton:(id)arg2 {
    void (^runOrig)(void) = ^{
        %orig;
    };
    if ([SCIUtils getBoolPref:@"like_confirm"]) {
        [SCIUtils showConfirmation:runOrig];
    } else {
        runOrig();
    }
}
- (void)commentCell:(id)arg1 didTapLikedByButtonForUser:(id)arg2 {
    void (^runOrig)(void) = ^{
        %orig;
    };
    if ([SCIUtils getBoolPref:@"like_confirm"]) {
        [SCIUtils showConfirmation:runOrig];
    } else {
        runOrig();
    }
}
- (void)commentCellDidLongPressOnLikeButton:(id)arg1 {
    void (^runOrig)(void) = ^{
        %orig;
    };
    if ([SCIUtils getBoolPref:@"like_confirm"]) {
        [SCIUtils showConfirmation:runOrig];
    } else {
        runOrig();
    }
}
- (void)commentCellDidEndLongPressOnLikeButton:(id)arg1 {
    void (^runOrig)(void) = ^{
        %orig;
    };
    if ([SCIUtils getBoolPref:@"like_confirm"]) {
        [SCIUtils showConfirmation:runOrig];
    } else {
        runOrig();
    }
}
- (void)commentCellDidDoubleTap:(id)arg1 {
    void (^runOrig)(void) = ^{
        %orig;
    };
    if ([SCIUtils getBoolPref:@"like_confirm"]) {
        [SCIUtils showConfirmation:runOrig];
    } else {
        runOrig();
    }
}
%end

%hook IGFeedItemPreviewCommentCell
- (void)_didTapLikeButton {
    void (^runOrig)(void) = ^{
        %orig;
    };
    if ([SCIUtils getBoolPref:@"like_confirm"]) {
        [SCIUtils showConfirmation:runOrig];
    } else {
        runOrig();
    }
}
%end

// DM like button
%hook IGDirectThreadViewController
- (void)_didTapLikeButton {
    void (^runOrig)(void) = ^{
        %orig;
    };
    if ([SCIUtils getBoolPref:@"like_confirm"]) {
        [SCIUtils showConfirmation:runOrig];
    } else {
        runOrig();
    }
}
%end