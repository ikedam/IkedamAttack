//
//  EnemyLocator.h
//  Attack
//
//  Created by minidam on 11/05/11.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import <UIKit/UIKit.h>
#import <QuartzCore/QuartzCore.h>


@protocol EnemyLocator<NSObject>

- (NSArray*)getEnemyListOnLayer: (CALayer*)layer;

@end
