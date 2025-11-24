//
//  MapEnemyLocator.h
//  Attack
//
//  Created by minidam on 11/05/14.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "BaseEnemyLocator.h"
#import "EnemyParameter.h"

@interface MapEnemyLocator : BaseEnemyLocator {
@private
	NSString* enemyMap_;
	NSMutableArray* enemyParameterList_;
}

@property(copy) NSString* enemyMap;

@end
