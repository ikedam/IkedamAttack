//
//  SimpleEnemyLocator.h
//  Attack
//
//  Created by minidam on 11/05/11.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "EnemyLocator.h"
#import "Enemy.h"

@interface BaseEnemyLocator : NSObject<EnemyLocator> {
@private
	NSInteger baseX_;
	NSInteger baseY_;
	NSInteger hits_;
	NSInteger showSpan_;
	NSInteger hideSpan_;
}

@property(assign) NSInteger baseX;
@property(assign) NSInteger baseY;
@property(assign) NSInteger hits;
@property(assign) NSInteger showSpan;
@property(assign) NSInteger hideSpan;

- (Enemy*)createEnemyLayer:(CALayer *)layer col:(NSInteger)col row:(NSInteger)row;

@end
