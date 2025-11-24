//
//  GameParameter.m
//  Attack
//
//  Created by minidam on 11/05/08.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import "GameParameter.h"
#import "Constatns.h"

@interface GameParameter ();

- (void)setupDefaultValues;

@end

@implementation GameParameter

@synthesize enemyLocator=enemyLocator_;
@synthesize itemGenerator=itemGenerator_;
@synthesize weight=weight_;
@synthesize curry=curry_;
@synthesize items=items_;

- (id)init{
	if((self = [super init]) != nil){
		[self setupDefaultValues];
	}
	return self;
}

- (void)dealloc{
	self.enemyLocator = nil;
	self.itemGenerator = nil;
	self.weight = nil;
	self.curry = nil;
	self.items = nil;
	[super dealloc];
}

- (void)setupDefaultValues{
	self.enemyLocator = [NSDictionary dictionary];
	self.itemGenerator = [NSDictionary dictionary];
	self.weight = [NSDictionary dictionary];
	self.curry = [NSDictionary dictionary];
	self.items = [NSDictionary dictionary];
}

- (id<EnemyLocator>)getEnemyLocator{
	Class class = NSClassFromString([self.enemyLocator valueForKey: @"class"]);
	if(class == nil){
		class = NSClassFromString(@"BaseEnemyLocator");
	}
	id<EnemyLocator> obj = [[[class performSelector: @selector(alloc)] init] autorelease];
	for(NSString* key in [self.enemyLocator allKeys]){
		if([key isEqual: @"class"]){
			continue;
		}
		[(NSObject*)obj setValue: [self.enemyLocator valueForKey: key] forKey: key];
	}
	return obj;
}

- (id<ItemGenerator>)getItemGenerator{
	Class class = NSClassFromString([self.itemGenerator valueForKey: @"class"]);
	if(class == nil){
		class = NSClassFromString(@"BaseItemGenerator");
	}
	id<ItemGenerator> obj = [[[class performSelector: @selector(alloc)] init] autorelease];
	for(NSString* key in [self.itemGenerator allKeys]){
		if([key isEqual: @"class"]){
			continue;
		}
		[(NSObject*)obj setValue: [self.itemGenerator valueForKey: key] forKey: key];
	}
	return obj;
}

@end
