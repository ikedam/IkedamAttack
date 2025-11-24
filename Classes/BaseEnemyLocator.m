//
//  SimpleEnemyLocator.m
//  Attack
//
//  Created by minidam on 11/05/11.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import "BaseEnemyLocator.h"
#import "Constatns.h"

@implementation BaseEnemyLocator

@synthesize baseX=baseX_;
@synthesize baseY=baseY_;
@synthesize hits=hits_;
@synthesize showSpan=showSpan_;
@synthesize hideSpan=hideSpan_;

- (id)init{
	if((self = [super init]) != nil){
		self.hits = 1;
	}
	return self;
}

- (Enemy*)createEnemyLayer: (CALayer*) layer col: (NSInteger)col row: (NSInteger)row{
	int posX = kEnemyLeft + self.baseX * kEnemyStep + col * kEnemyXDist;
	int posY = kEnemyTop  + self.baseY * kEnemyDownStep + row * kEnemyYDist;
	Enemy* enemy = [[[Enemy alloc] initWithLayer: layer
											   x: posX
											   y: posY
					 ] autorelease];
	enemy.hits = self.hits;
	enemy.showSpan = self.showSpan;
	enemy.hideSpan = self.hideSpan;
	return enemy;
}

- (NSArray*)getEnemyListOnLayer: (CALayer*)layer{
	NSMutableArray* ary = [NSMutableArray arrayWithCapacity: 0];
	for(int y = kEnemyRows - 1; y >= 0; --y){
		for(int x = 0; x < kEnemyCols; ++x){
			[ary addObject: [self createEnemyLayer: layer col: x row: y]];
		}
	}
	return ary;
}
@end
