#import "../../Utils.h"
#import "../../InstagramHeaders.h"

// Channels dms tab (header)
%hook IGDirectInboxHeaderSectionController
- (id)viewModel {
    id origModel = %orig;
    if ([[origModel title] isEqualToString:@"Suggested"]) {
        if ([SCIUtils getBoolPref:@"no_suggested_chats"]) {
            NSLog(@"[SCInsta] Hiding suggested chats (header: channels tab)");
            return nil;
        }
    }
    return origModel;
}
%end