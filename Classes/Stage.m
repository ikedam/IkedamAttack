//
//  Stage.m
//  Attack
//
//  Created by minidam on 11/05/08.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import "Stage.h"

@interface Stage ();

@property(retain) NSMutableDictionary* titleMap;
@property(retain) NSMutableDictionary* storyMap;
@property(retain) NSDictionary* typeKeyMap;
@property(retain) GameParameter* gameParameter;
@property(assign) enum StageXmlParseState parseState;
@property(retain) NSMutableString* workingString;
@property(retain) NSMutableDictionary* currentGroup;
@property(copy) NSString* currentGroupName;
@property(copy) NSString* currentKey;
@property(retain) NSDictionary* currentAttributes;

-(BOOL)loadFromXml: (NSURL*)url;
-(NSString*)getTrimmedString;
-(void)setTitle: (NSString*)title forKey: (NSString*)key;
-(void)setStory: (NSString*)story forKey: (NSString*)key;

@end


@implementation Stage

@synthesize stageNum=stageNum_;
@synthesize titleMap=titleMap_;
@synthesize storyMap=storyMap_;
@synthesize typeKeyMap=typeKeyMap_;
@synthesize gameParameter=gameParameter_;
@synthesize parseState=parseState_;
@synthesize workingString=workingString_;
@synthesize currentGroupName=currentGroupName_;
@synthesize currentGroup=currentGroup_;
@synthesize currentKey=currentKey_;
@synthesize currentAttributes=currentAttributes_;
@synthesize completed=completed_;
@synthesize open=open_;

- (id)init{
	if((self = [super init]) != nil){
		self.typeKeyMap = [NSDictionary dictionaryWithObjectsAndKeys:
						   kStoryKeyAdult, [NSNumber numberWithInteger: kPreferenceStoryTypeAdult],
						   kStoryKeyChild, [NSNumber numberWithInteger: kPreferenceStoryTypeChild],
						   kStoryKeyEnglish, [NSNumber numberWithInteger: kPreferenceStoryTypeEnglish],
						   nil
						   ];
	}
	return self;
}

- (id)initFromXml: (NSURL*)url{
	if((self = [self init]) != nil){
		if(![self loadFromXml: url]){
			[self release];
			return nil;
		}
	}
	return self;
}

- (void)dealloc{
	self.titleMap = nil;
	self.storyMap = nil;
	self.typeKeyMap = nil;
	self.workingString = nil;
	self.gameParameter = nil;
	self.currentGroup = nil;
	self.currentGroupName = nil;
	self.currentKey = nil;
	self.currentAttributes = nil;
	[super dealloc];
}

- (NSString*)stageNameForType: (enum PreferenceStoryType)storyType{
	NSString* stageName;
	switch(storyType){
		case kPreferenceStoryTypeChild:
			/*
			stageName = [NSString stringWithFormat: @"だい%dわ", self.stageNum];
			break;
			 */
		case kPreferenceStoryTypeEnglish:
			stageName = [NSString stringWithFormat: @"Stage%d", self.stageNum];
			break;
		default:
			stageName = [NSString stringWithFormat: @"第%d話", self.stageNum];
			break;
	}
	return stageName;
}

- (NSString*)title{
	return [self titleForType: kStoryTypeDefault];
}

- (NSString*)story{
	return [self storyForType: kStoryTypeDefault];
}

- (NSString*)titleForType:(enum PreferenceStoryType)storyType{
	NSString* title = [self.titleMap objectForKey:
					   [self.typeKeyMap objectForKey:
						[NSNumber numberWithInt: storyType]
						]
					   ];
	if(title == nil){
		title = [self.titleMap objectForKey: kStoryKeyDefault];
	}
	return title;
}

- (NSString*)storyForType:(enum PreferenceStoryType)storyType{
	NSString* story = [self.storyMap objectForKey:
					   [self.typeKeyMap objectForKey:
						[NSNumber numberWithInt: storyType]
						]
					   ];
	if(story == nil){
		story = [self.storyMap objectForKey: kStoryKeyDefault];
	}
	return story;
}

-(void)setTitle: (NSString*)title forKey: (NSString*)key{
	[self.titleMap setObject: [title copyWithZone: NULL]
					  forKey: (key != nil)?key:kStoryKeyDefault
	 ];
}

-(void)setStory: (NSString*)story forKey: (NSString*)key{
	[self.storyMap setObject: [story copyWithZone: NULL]
					  forKey: (key != nil)?key:kStoryKeyDefault
	 ];
}

// XMLファイルからステージデータを読み込み
- (BOOL)loadFromXml:(NSURL *)url{
	NSXMLParser* parser = [[[NSXMLParser alloc] initWithContentsOfURL: url] autorelease];
	[parser setDelegate: self];
	self.parseState = kStageXmlParseStateInit;
	self.titleMap = [NSMutableDictionary dictionaryWithCapacity: 0];
	self.storyMap = [NSMutableDictionary dictionaryWithCapacity: 0];
	if(![parser parse]){
		NSLog(@"%@", [[parser parserError] localizedDescription]);
		return NO;
	}
	return YES;
}

/*
 <stage>
   <title>----</title>
   <story>----</story>
   <gameParameter>
   </gameParameter>
 </stage>
 */

struct XmlElements{
	NSString* elementName;
	enum StageXmlParseState beforeState;
	enum StageXmlParseState afterState;
} xmlElements[] =
{
	{@"stage", kStageXmlParseStateInit, kStageXmlParseStateRoot},
	{@"title", kStageXmlParseStateRoot, kStageXmlParseStateTitle},
	{@"story", kStageXmlParseStateRoot, kStageXmlParseStateStory},
	{@"gameParameter", kStageXmlParseStateRoot, kStageXmlParseStateGameParameter},
	{nil, kStageXmlParseStateInit, kStageXmlParseStateInit},
};

- (NSString*)getTrimmedString{
	NSCharacterSet* charsToTrim = [NSCharacterSet characterSetWithCharactersInString:@" \r\n"];
	return [self.workingString stringByTrimmingCharactersInSet:charsToTrim];	
}

- (void)setParseState:(enum StageXmlParseState)state{
	enum StageXmlParseState oldState = self.parseState;
	if(state == oldState){
		return;
	}
	
	switch(oldState){
		case kStageXmlParseStateTitle:
			[self setTitle: [self getTrimmedString]
					forKey: [self.currentAttributes objectForKey: @"type"]
			 ];
			self.workingString = nil;
			break;
		case kStageXmlParseStateStory:
			[self setStory: [self getTrimmedString]
					forKey: [self.currentAttributes objectForKey: @"type"]
			 ];
			self.workingString = nil;
			break;
		case kStageXmlParseStateGameParameterGroup:
			if(state == kStageXmlParseStateGameParameter){
				[self.gameParameter setValue: self.currentGroup forKey: self.currentGroupName];
				self.currentGroup = nil;
			}
			break;
		case kStageXmlParseStateGameParameterKey:
			[self.currentGroup setValue: [self getTrimmedString] forKey: self.currentKey];
			self.workingString = nil;
			break;
	}
	
	switch(state){
		case kStageXmlParseStateTitle:
		case kStageXmlParseStateStory:
		case kStageXmlParseStateGameParameterKey:
			self.workingString = [NSMutableString stringWithCapacity: 0];
			break;
		case kStageXmlParseStateGameParameter:
			if(oldState == kStageXmlParseStateRoot){
				self.gameParameter = [[[GameParameter alloc] init] autorelease];
			}
			break;
		case kStageXmlParseStateGameParameterGroup:
			if(oldState == kStageXmlParseStateGameParameter){
				self.currentGroup = [NSMutableDictionary dictionaryWithCapacity: 0];
			}
			break;
	}
	
	parseState_ = state;
}

- (void)parser:(NSXMLParser *)parser
didStartElement:(NSString *)elementName
  namespaceURI:(NSString *)namespaceURI
 qualifiedName:(NSString *)qualifiedName
	attributes:(NSDictionary *)attributeDict{
	switch(self.parseState){
		case kStageXmlParseStateGameParameter:
			self.currentGroupName = elementName;
			self.parseState = kStageXmlParseStateGameParameterGroup;
			break;
		case kStageXmlParseStateGameParameterGroup:
			self.currentKey = elementName;
			self.parseState = kStageXmlParseStateGameParameterKey;
			break;
		default:
			for(int i = 0; xmlElements[i].elementName != nil; ++i){
				if([elementName isEqual: xmlElements[i].elementName]){
					if(self.parseState == xmlElements[i].beforeState){
						self.currentAttributes = attributeDict;
						self.parseState = xmlElements[i].afterState;
					}else{
						NSLog(@"unexpected start element: %s", elementName);
						[parser abortParsing];
					}
					return;
				}
			}
			NSLog(@"unknown element: %@", elementName);
			break;
	}			
}

- (void)parser:(NSXMLParser *)parser
 didEndElement:(NSString *)elementName
  namespaceURI:(NSString *)namespaceURI
 qualifiedName:(NSString *)qName{
	switch(self.parseState){
		case kStageXmlParseStateGameParameterGroup:
			self.parseState = kStageXmlParseStateGameParameter;
			self.currentGroupName = nil;
			break;
		case kStageXmlParseStateGameParameterKey:
			self.parseState = kStageXmlParseStateGameParameterGroup;
			self.currentKey = nil;
			break;
		default:
			for(int i = 0; xmlElements[i].elementName != nil; ++i){
				if([elementName isEqual: xmlElements[i].elementName]){
					if(self.parseState == xmlElements[i].afterState){
						self.parseState = xmlElements[i].beforeState;
						self.currentAttributes = nil;
					}else{
						NSLog(@"unexpected end element: %s", elementName);
						[parser abortParsing];
					}
					return;
				}
			}
			NSLog(@"unknown element: %@", elementName);
			break;
	}
}

- (void)parser:(NSXMLParser *)parser foundCharacters:(NSString *)string{
	switch(self.parseState){
		case kStageXmlParseStateTitle:
		case kStageXmlParseStateStory:
		case kStageXmlParseStateGameParameterKey:
			[self.workingString appendString: string];
			break;
	}
}


@end
