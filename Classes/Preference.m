//
//  Preference.m
//  Attack
//
//  Created by minidam on 11/05/28.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import "Preference.h"

@implementation Preference

@synthesize storyType=storyType_;
@synthesize stampType=stampType_;

+ (void)initialize{
	NSUserDefaults* defaults = [NSUserDefaults standardUserDefaults];
	[defaults registerDefaults: [NSDictionary dictionaryWithObjectsAndKeys:
								 [NSNumber numberWithInteger: kPreferenceStoryTypeAdult],
								 kDefaultStoryTypeKey,
								 [NSNumber numberWithInteger: kPreferenceStampType1],
								 kDefaultStampTypeKey,
								 nil
								 ]
	 ];
}

- (id)init{
	if((self = [super init]) != nil){
		[self loadPreference];
	}
	return self;
}

+ (NSString*)stampImageNameOf: (enum PreferenceStampType)stampType{
	switch(stampType){
		case kPreferenceStampType1:
			return @"stamp01.png";
		case kPreferenceStampType2:
			return @"stamp02.png";
	}
	return @"stamp01.png";
}

- (NSString*)stampImageName{
	return [self.class stampImageNameOf: self.stampType];
}

- (void)setStoryType:(enum PreferenceStoryType)storyType{
	if(self.storyType == storyType){
		return;
	}
	storyType_ = storyType;
	NSUserDefaults* defaults = [NSUserDefaults standardUserDefaults];
	[defaults setInteger: self.storyType forKey: kDefaultStoryTypeKey];
	[defaults setInteger: self.stampType forKey: kDefaultStampTypeKey];	
}

- (void)loadPreference{
	// 保存処理を呼び出さないように直接設定。
	NSUserDefaults* defaults = [NSUserDefaults standardUserDefaults];
	storyType_ = [defaults integerForKey: kDefaultStoryTypeKey];
	stampType_ = [defaults integerForKey: kDefaultStampTypeKey];
}



@end
