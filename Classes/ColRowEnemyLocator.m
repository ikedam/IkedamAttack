//
//  ColRowEnemyLocator.m
//  Attack
//
//  Created by minidam on 11/05/11.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import "ColRowEnemyLocator.h"
#import "Constatns.h"
#import "Enemy.h"

@interface ColRowEnemyLocator ();

@property(assign) NSInteger cols;
@property(assign) NSInteger rows;

@end

@implementation ColRowEnemyLocator

@synthesize cols=cols_;
@synthesize rows=rows_;

- (id)init{
	if((self = [super init]) != nil){
		self.cols = kEnemyCols;
		self.rows = kEnemyRows;
	}
	return self;
}

- (NSArray*)getEnemyListOnLayer: (CALayer*)layer{
	NSMutableArray* ary = [NSMutableArray arrayWithCapacity: 0];
	for(int y = self.rows - 1; y >= 0; --y){
		for(int x = 0; x < self.cols; ++x){
			[ary addObject: [self createEnemyLayer: layer col: x row: y]];
		}
	}
	return ary;
}

@end
