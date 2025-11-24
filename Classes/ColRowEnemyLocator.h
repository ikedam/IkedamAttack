//
//  ColRowEnemyLocator.h
//  Attack
//
//  Created by minidam on 11/05/11.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "EnemyLocator.h"
#import "BaseEnemyLocator.h"


@interface ColRowEnemyLocator : BaseEnemyLocator {
@private
	NSInteger cols_;
	NSInteger rows_;
}

@end
