//
//  Shooter.h
//  Attack
//
//  Created by minidam on 11/04/24.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <QuartzCore/QuartzCore.h>


enum ShooterStatus {
	kShooterStatusUnknown,
	kShooterStatusFireLeft,
	kShooterStatusFireRight,
	kShooterStatusGoLeft,
	kShooterStatusGoRight,
	kShooterStatusGetLeft,
	kShooterStatusGetRight,
	kShooterStatusEatLeft1,
	kShooterStatusEatLeft2,
	kShooterStatusEatRight1,
	kShooterStatusEatRight2,
};

@interface Shooter : NSObject {
@private
	CALayer* mainLayer_;
	CALayer* goLeftLayer_;
	CALayer* getLeftLayer_;
	CALayer* goRightLayer_;
	CALayer* getRightLayer_;
	CALayer* fireLayer_;
	CALayer* eat1Layer_;
	CALayer* eat2Layer_;
	enum ShooterStatus status_;
	NSInteger stateCountdown_;
	NSInteger eatCountdown_;
	NSInteger eatSpan_;
}

@property(readonly) CGPoint position;
@property(assign) NSInteger eatSpan;

- (id)initWithLayer: (CALayer*)layer x: (int)x y: (int)y;
- (CGRect)leftTouchRect;
- (CGRect)rightTouchRect;
- (CGRect)fireTouchRect;
- (void)goRight;
- (void)goLeft;
- (BOOL)fire;
- (void)eat;
- (void)get;
- (void)tick;
- (CGRect)hitRect;

@end
