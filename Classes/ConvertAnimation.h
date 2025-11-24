//
//  ConvertAnimation.h
//  Attack
//
//  Created by minidam on 11/05/22.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "ConvertAnimateIcon.h"

@interface ConvertAnimation : NSObject {
@private
	NSInteger frames_;
	NSInteger currentFrame_;
	NSMutableArray* icons_;
}

@property NSInteger frames;

- (void)addAnimation: (CALayer*)layer moveTo: (CGPoint)destPos;
- (BOOL)tick;
- (void)removeLayers;

@end
