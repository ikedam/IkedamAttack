//
//  HowtoController.h
//  Attack
//
//  Created by minidam on 11/06/01.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "Preference.h"
#import "HowtoControllerDelegate.h"


@interface HowtoController : NSObject {
@private
	IBOutlet UIView* view_;
	IBOutlet UIView* bannerBaseView_;
	IBOutlet UIWebView* webView_;
	id<HowtoControllerDelegate> delegate_;

}

@property(retain,readonly) UIView* view;
@property(retain,readonly) UIView* bannerBaseView;
@property(assign) id<HowtoControllerDelegate> delegate;

- (id)initFromNibForStoryType: (enum PreferenceStoryType)storyType;
- (IBAction)donePressed: (id)sender;

@end
