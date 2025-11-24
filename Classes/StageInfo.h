//
//  StageInfo.h
//  Attack
//
//  Created by minidam on 11/05/08.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import "Stage.h"
#import "Preference.h"

#define kClosedStory @"??????"

@interface StageInfo : NSObject {
@private
	IBOutlet UIView* view_;
	IBOutlet UILabel* stageLabel_;
	IBOutlet UILabel* titleLabel_;
	IBOutlet UITextView* storyTextView_;
	UIImageView* stampView_;
	
	Stage* stage_;
	NSString* stampImageName_;
	enum PreferenceStoryType storyType_;
}

@property(readonly,retain) UIView* view;
@property(retain) Stage* stage;
@property(copy) NSString* stampImageName;
@property(assign) enum PreferenceStoryType storyType;

- (id)initFromNib;

@end
