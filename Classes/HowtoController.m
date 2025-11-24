//
//  HowtoController.m
//  Attack
//
//  Created by minidam on 11/06/01.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import "HowtoController.h"

@interface HowtoController ();

@property(retain,readwrite) UIView* view;
@property(retain,readwrite) UIView* bannerBaseView;
@property(retain) UIWebView* webView;

- (void)showHowtoFor: (enum PreferenceStoryType)storyType;

@end


@implementation HowtoController

@synthesize view=view_;
@synthesize bannerBaseView=bannerBaseView_;
@synthesize webView=webView_;
@synthesize delegate=delegate_;

- (id)initFromNibForStoryType: (enum PreferenceStoryType)storyType{
	if((self = [self init]) != nil){
		[[NSBundle mainBundle] loadNibNamed: @"HowtoController"
									  owner: self
									options: nil
		 ];
		[self showHowtoFor: storyType];
	}
	return self;
}

- (void)dealloc{
	self.delegate = nil;
	self.bannerBaseView = nil;
	self.view = nil;
	[super dealloc];
}

- (IBAction)donePressed: (id)sender{
	[self.delegate didHowtoFinished];
}


- (void)showHowtoFor:(enum PreferenceStoryType)storyType{
	NSString *path = [[NSBundle mainBundle] pathForResource:@"index" ofType:@"html"];
	NSURL *url = [NSURL fileURLWithPath:path];
	NSURLRequest *req = [NSURLRequest requestWithURL:url];
	[self.webView loadRequest:req];
}

@end
