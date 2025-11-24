//
//  Stage.h
//  Attack
//
//  Created by minidam on 11/05/08.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "GameParameter.h"
#import "Preference.h"

#define kStoryKeyAdult @"adult"
#define kStoryKeyChild @"child"
#define kStoryKeyEnglish @"en"
#define kStoryTypeDefault kPreferenceStoryTypeAdult
#define kStoryKeyDefault kStoryKeyAdult

enum StageXmlParseState {
	kStageXmlParseStateInit,
	kStageXmlParseStateRoot,
	kStageXmlParseStateStory,
	kStageXmlParseStateTitle,
	kStageXmlParseStateGameParameter,
	kStageXmlParseStateGameParameterGroup,
	kStageXmlParseStateGameParameterKey,
};

@interface Stage : NSObject <NSXMLParserDelegate> {
@private
	NSInteger stageNum_;
	NSDictionary* typeKeyMap_;
	NSMutableDictionary* titleMap_;
	NSMutableDictionary* storyMap_;
	GameParameter* gameParameter_;
	enum StageXmlParseState parseState_;
	NSMutableString* workingString_;
	NSMutableDictionary* currentGroup_;
	NSString* currentGroupName_;
	NSString* currentKey_;
	NSDictionary* currentAttributes_;
	BOOL completed_;
	BOOL open_;
}

@property(assign) NSInteger stageNum;
@property(readonly) NSString* title;
@property(readonly) NSString* story;
@property(readonly, retain) GameParameter* gameParameter;
@property(assign) BOOL completed;
@property(assign) BOOL open;
		  
- (id)initFromXml: (NSURL*)url;
- (NSString*)stageNameForType: (enum PreferenceStoryType)storyType;
- (NSString*)titleForType: (enum PreferenceStoryType)storyType;
- (NSString*)storyForType: (enum PreferenceStoryType)storyType;

@end
