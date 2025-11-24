//
//  MapEnemyLocator.m
//  Attack
//
//  Created by minidam on 11/05/14.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import "MapEnemyLocator.h"
#import "Constatns.h"
#import "Enemy.h"

@interface MapEnemyLocator ();

@property(retain) NSMutableArray* enemyParameterList;

@end

@implementation MapEnemyLocator

@synthesize enemyParameterList=enemyParameterList_;
@synthesize enemyMap=enemyMap_;

- (id)init{
	if((self = [super init]) != nil){
		self.enemyMap = @"1";
	}
	return self;
}

- (void)dealloc{
	self.enemyMap = nil;
	[super dealloc];
}

- (void)setEnemyMap:(NSString *)enemyMap{
	if(enemyMap == nil){
		[enemyMap_ release];
		self.enemyParameterList = nil;
		return;
	}
	
	NSMutableArray* enemyParameterList = [NSMutableArray arrayWithCapacity: 0];
	
	/*¥r¥nを¥nに置き換え*/
	NSString* lfEnemyMap = [enemyMap stringByReplacingOccurrencesOfString: @"\r\n" withString: @"\n"];
	/*enemyMapを行ごとに分解*/
	NSArray* enemyMapLine = [lfEnemyMap componentsSeparatedByCharactersInSet: [NSCharacterSet newlineCharacterSet]];
	
	// 右下から順に敵のデータを抽出
	int y = [enemyMapLine count];
	for(NSString* enemyLine in [enemyMapLine reverseObjectEnumerator]){
		y -= 1;
		enemyLine = [enemyLine stringByTrimmingCharactersInSet: [NSCharacterSet whitespaceCharacterSet]];
		for(int x = 0; x < [enemyLine length]; ++x){
			unichar c = [enemyLine characterAtIndex: x];
			NSInteger hits =
				('0' <= c && c <= '9')?c - '0':
				('a' <= c && c <= 'z')?c - 'a' + 10:
				('A' <= c && c <= 'Z')?c - 'A' + 10:
				0;
			if(hits <= 0){
				continue;
			}
			EnemyParameter* enemyParameter = [EnemyParameter x: x y: y hits: hits];
			[enemyParameterList addObject: enemyParameter];
		}
	}
	
	if([enemyParameterList count] <= 0){
		self.enemyMap = nil;
		return;
	}
	
	[enemyMap_ release];
	enemyMap_ = [enemyMap copyWithZone: NULL];
	self.enemyParameterList = enemyParameterList;
}

- (NSArray*)getEnemyListOnLayer: (CALayer*)layer{
	NSMutableArray* ary = [NSMutableArray arrayWithCapacity: 0];
	for(EnemyParameter* enemyParameter in self.enemyParameterList){
		Enemy* enemy = [self createEnemyLayer: layer col: enemyParameter.x row: enemyParameter.y];
		enemy.hits = enemyParameter.hits;
		[ary addObject: enemy];
	}
	return ary;
}

@end
