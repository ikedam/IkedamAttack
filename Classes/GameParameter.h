//
//  GameParameter.h
//  Attack
//
//  Created by minidam on 11/05/08.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "EnemyLocator.h"
#import "ItemGenerator.h"


@interface GameParameter : NSObject {
@private
	NSDictionary* enemyLocator_;
	NSDictionary* itemGenerator_;
	NSDictionary* items_;
	NSDictionary* weight_;
	NSDictionary* curry_;
}

@property(retain) NSDictionary* enemyLocator;
@property(retain) NSDictionary* itemGenerator;
@property(retain) NSDictionary* items;
@property(retain) NSDictionary* weight;
@property(retain) NSDictionary* curry;

- (id<EnemyLocator>)getEnemyLocator;
- (id<ItemGenerator>)getItemGenerator;

@end
