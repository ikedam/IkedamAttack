//
//  EnemyParameter.m
//  Attack
//
//  Created by minidam on 11/05/14.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import "EnemyParameter.h"


@implementation EnemyParameter

@synthesize x=x_;
@synthesize y=y_;
@synthesize hits=hits_;

+ (id)x: (NSInteger)x y: (NSInteger)y hits: (NSInteger)hits{
	EnemyParameter* p = [[[EnemyParameter alloc] init] autorelease];
	p.x = x;
	p.y = y;
	p.hits = hits;
	
	return p;
}

@end
