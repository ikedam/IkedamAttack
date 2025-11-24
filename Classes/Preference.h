//
//  Preference.h
//  Attack
//
//  Created by minidam on 11/05/28.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import <Foundation/Foundation.h>

#define kDefaultStoryTypeKey @"storyType"
#define kDefaultStampTypeKey @"stampType"

enum PreferenceStoryType{
	kPreferenceStoryTypeAdult = 0,
	kPreferenceStoryTypeChild,
	kPreferenceStoryTypeEnglish,
};

enum PreferenceStampType{
	kPreferenceStampType1 = 0,
	kPreferenceStampType2,
};

@interface Preference : NSObject {
@private
	enum PreferenceStoryType storyType_;
	enum PreferenceStampType stampType_;
}

@property(readonly) NSString* stampImageName;
@property(assign) enum PreferenceStoryType storyType;
@property(assign) enum PreferenceStampType stampType;

+ (NSString*)stampImageNameOf: (enum PreferenceStampType)stampType;
-(void)loadPreference;


@end
