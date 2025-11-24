//
//  Shot.h
//  Attack
//
//  Created by minidam on 11/05/04.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <QuartzCore/QuartzCore.h>

enum ShotStatus {
	kShotStatusUnknown,
	kShotStatusRunning,
	kShotStatusRunout,
};

@interface Shot : NSObject {
@private
	CALayer* mainLayer_;
	enum ShotStatus status_;
	NSInteger slide_;
}

@property(readonly) CGPoint position;
@property(readonly) enum ShotStatus status;
@property(assign) NSInteger slide;

- (id)initWithLayer: (CALayer*)layer x: (int)x y: (int)y;
- (void)ascend;
- (CGRect)hitRect;

@end
