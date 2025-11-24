//
//  EnemyParameter.h
//  Attack
//
//  Created by minidam on 11/05/14.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import <Foundation/Foundation.h>


@interface EnemyParameter : NSObject {
@private
	NSInteger x_;
	NSInteger y_;
	NSInteger hits_;
}

@property(assign) NSInteger x;
@property(assign) NSInteger y;
@property(assign) NSInteger hits;

+ (id)x: (NSInteger)x y: (NSInteger)y hits: (NSInteger)hits;

@end
