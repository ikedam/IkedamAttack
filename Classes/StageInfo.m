//
//  StageInfo.m
//  Attack
//
//  Created by minidam on 11/05/08.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import "StageInfo.h"

@interface StageInfo ();

@property(retain) UIView* view;
@property(retain) UILabel* stageLabel;
@property(retain) UILabel* titleLabel;
@property(retain) UITextView* storyTextView;
@property(retain) UIImageView* stampView;

@property(copy) NSString* stageName;
@property(copy) NSString* title;
@property(copy) NSString* story;
@property(assign) BOOL completed;

@end

@implementation StageInfo

@synthesize view=view_;
@synthesize stage=stage_;
@synthesize stageLabel=stageLabel_;
@synthesize titleLabel=titleLabel_;
@synthesize storyTextView=storyTextView_;
@synthesize stampView=stampView_;
@synthesize stampImageName=stampImageName_;
@synthesize storyType=storyType_;

-(void)setStampView:(UIImageView *)stampView{
	if(stampView_ != stampView){
		[stampView_ removeFromSuperview];
		[stampView_ release];
		
		stampView_ = stampView;
		[stampView retain];
	}
}

-(void)setStampImageName:(NSString *)stampImageName{
	if(stampImageName_ != stampImageName && ![stampImageName_ isEqual: stampImageName]){
		[stampImageName_ release];
		stampImageName_ = [stampImageName copyWithZone: NULL];
		if(self.completed){
			self.completed = NO;
			self.completed = YES;
		}
	}
}

-(void)setStoryType:(enum PreferenceStoryType)storyType{
	if(storyType_ != storyType){
		storyType_ = storyType;
		if(self.stage != nil){
			self.stageName = [self.stage stageNameForType: self.storyType];
			self.title = [self.stage titleForType: self.storyType];
			self.story = self.stage.open?[self.stage storyForType: self.storyType]:kClosedStory;
		}
	}
}

-(id)initFromNib{
	if((self = [self init]) != nil){
		[[NSBundle mainBundle] loadNibNamed: @"StageInfo"
									  owner: self
									options: nil
		 ];
		self.stage = nil;
	}
	return self;
}

-(void)dealloc{
	self.stageLabel = nil;
	self.titleLabel = nil;
	self.storyTextView = nil;
	self.stampView = nil;
	self.view = nil;
	self.stage = nil;
	[super dealloc];
}

-(void)setStageName:(NSString*)stageName{
	self.stageLabel.text = stageName;
}

-(NSString*)stageName{
	return self.stageLabel.text;
}

-(void)setTitle:(NSString *)title{
	self.titleLabel.text = title;
}

-(NSString*)title{
	return self.titleLabel.text;
}

-(void)setStory:(NSString *)story{
	self.storyTextView.text = story;
	self.storyTextView.contentOffset = CGPointMake(0, 0);
}

-(NSString*)story{
	return self.storyTextView.text;
}

-(void)setCompleted:(BOOL)completed{
	if(!completed){
		self.stampView = nil;
		return;
	}
	
	UIImage* image = [UIImage imageNamed: self.stampImageName];
	self.stampView = [[[UIImageView alloc] initWithImage: image] autorelease];
	float x = (self.view.frame.size.width - self.stampView.frame.size.width) / 2;
	float y = (self.view.frame.size.height - self.stampView.frame.size.height) / 2;
	self.stampView.frame = CGRectMake(
									  x,
									  y,
									  self.stampView.frame.size.width,
									  self.stampView.frame.size.height
	);
	self.stampView.alpha = 0.3;
	[self.view insertSubview: self.stampView atIndex: 0];
}

-(BOOL)completed{
	return (self.stampView != nil);
}

-(void)setStage:(Stage *)stage{
	[stage_ release];
	stage_ = [stage retain];
	
	if(stage_ != nil){
		self.stageName = [stage_ stageNameForType: self.storyType];
		self.title = [stage_ titleForType: self.storyType];
		self.story = stage_.open?[stage_ storyForType: self.storyType]:kClosedStory;
		self.completed = stage_.completed;
	}else{
		self.stageName = nil;
		self.title = nil;
		self.story = nil;
		self.completed = NO;
	}
}

@end
