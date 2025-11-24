//
//  Shooter.m
//  Attack
//
//  Created by minidam on 11/04/24.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import "Shooter.h"
#import "Constatns.h"

@interface Shooter ();
@property(retain) CALayer* mainLayer;
@property(retain) CALayer* goLeftLayer;
@property(retain) CALayer* goRightLayer;
@property(retain) CALayer* fireLayer;
@property(retain) CALayer* getLeftLayer;
@property(retain) CALayer* getRightLayer;
@property(retain) CALayer* eat1Layer;
@property(retain) CALayer* eat2Layer;
@property(assign) enum ShooterStatus status;
@property(assign) NSInteger stateCountdown;
@property(assign) NSInteger eatCountdown;

- (void)buildLayers;
- (CALayer*)addLayerImage: (NSString*)imageName x: (int)x y: (int)y;
- (void)processEat;

@end

@implementation Shooter

@synthesize mainLayer=mainLayer_;
@synthesize goLeftLayer=goLeftLayer_;
@synthesize goRightLayer=goRightLayer_;
@synthesize getLeftLayer=getLeftLayer_;
@synthesize getRightLayer=getRightLayer_;
@synthesize fireLayer=fireLayer_;
@synthesize eat1Layer=eat1Layer_;
@synthesize eat2Layer=eat2Layer_;
@synthesize status=status_;
@synthesize stateCountdown=stateCountdown_;
@synthesize eatCountdown=eatCountdown_;
@synthesize eatSpan=eatSpan_;

- (id)initWithLayer: (CALayer*)layer x: (int)x y: (int)y{
	if((self = [self init]) != nil){
		self.eatSpan = 30;
		[self buildLayers];
		self.status = kShooterStatusGoRight;
		[layer addSublayer: self.mainLayer];
		self.mainLayer.position = CGPointMake(x, y);
	}
	return self;
}

- (void)dealloc{
	[self.mainLayer removeFromSuperlayer];
	self.mainLayer = nil;
	self.fireLayer = nil;
	self.goRightLayer = nil;
	self.goLeftLayer = nil;
	self.getRightLayer = nil;
	self.getLeftLayer = nil;
	self.eat1Layer = nil;
	self.eat2Layer = nil;
	[super dealloc];
}

- (void)buildLayers{
	self.mainLayer = [CALayer layer];
	self.mainLayer.anchorPoint = CGPointMake(0, 0);
	self.mainLayer.frame = CGRectMake(
									  0,
									  0,
									  kShooterWidth,
									  kShooterHeight
									  );
	self.goRightLayer = [self addLayerImage: @"minidamr.png"
										  x: 2
										  y: 2
						 ];
	self.goLeftLayer = [self addLayerImage: @"minidaml.png"
										 x: 0
										 y: 2
						];
	self.getRightLayer = [self addLayerImage: @"minidamr_get.png"
										  x: -1
										  y: -9
						 ];
	self.getLeftLayer = [self addLayerImage: @"minidaml_get.png"
										 x: -1
										 y: -9
						];
	self.fireLayer = [self addLayerImage: @"minidam_fire.png"
									   x: 3
									   y: -6
					  ];
	self.eat1Layer = [self addLayerImage: @"minidam_eat1.png"
									   x: 2
									   y: 2
					  ];
	self.eat2Layer = [self addLayerImage: @"minidam_eat2.png"
									   x: 2
									   y: 2
					  ];
}

- (CALayer*)addLayerImage: (NSString*)imageName
					   x: (int)x
					   y: (int)y{
	CALayer* layer = [CALayer layer];
	layer.anchorPoint = CGPointMake(0, 0);
	UIImage* image = [UIImage imageNamed: imageName];
	layer.contents = (id)image.CGImage;
	layer.frame = CGRectMake(
							 x,
							 y,
							 image.size.width,
							 image.size.height
							 );
	layer.hidden = YES;
	[self.mainLayer addSublayer: layer];
	
	return layer;
}

// 表示状態の変更
- (void)setStatus: (enum ShooterStatus)newStatus{
	enum ShooterStatus oldStatus = self.status;
	
	if(oldStatus == newStatus){
		return;
	}
	
	switch(newStatus){
		case kShooterStatusGoLeft:
			self.goLeftLayer.hidden = NO;
			break;
		case kShooterStatusGoRight:
			self.goRightLayer.hidden = NO;
			break;
		case kShooterStatusGetLeft:
			self.getLeftLayer.hidden = NO;
			break;
		case kShooterStatusGetRight:
			self.getRightLayer.hidden = NO;
			break;
		case kShooterStatusFireLeft:
		case kShooterStatusFireRight:
			self.fireLayer.hidden = NO;
			break;
		case kShooterStatusEatLeft1:
		case kShooterStatusEatRight1:
			self.eat1Layer.hidden = NO;
			break;
		case kShooterStatusEatLeft2:
		case kShooterStatusEatRight2:
			self.eat2Layer.hidden = NO;
			break;
	}
	
	switch(oldStatus){
		case kShooterStatusGoLeft:
			self.goLeftLayer.hidden = YES;
			break;
		case kShooterStatusGoRight:
			self.goRightLayer.hidden = YES;
			break;
		case kShooterStatusGetLeft:
			self.getLeftLayer.hidden = YES;
			break;
		case kShooterStatusGetRight:
			self.getRightLayer.hidden = YES;
			break;
		case kShooterStatusFireLeft:
		case kShooterStatusFireRight:
			self.fireLayer.hidden = YES;
			break;
		case kShooterStatusEatLeft1:
		case kShooterStatusEatRight1:
			self.eat1Layer.hidden = YES;
			break;
		case kShooterStatusEatLeft2:
		case kShooterStatusEatRight2:
			self.eat2Layer.hidden = YES;
			break;
	}
	
	status_ = newStatus;
}

- (CGRect)leftTouchRect{
	CGRect fireRect = [self fireTouchRect];
	return CGRectMake(0,
					  fireRect.origin.y,
					  fireRect.origin.x,
					  fireRect.size.height);
}

- (CGRect)rightTouchRect{
	CGRect fireRect = [self fireTouchRect];
	return CGRectMake(fireRect.origin.x + fireRect.size.width,
					  fireRect.origin.y,
					  320,
					  fireRect.size.height);
}

- (CGRect)fireTouchRect{
	CGRect rect = self.mainLayer.frame;
	return CGRectMake(
					  rect.origin.x,
					  //rect.origin.y - rect.size.height,
					  -kScorebarHeight,
					  rect.size.width,
					  //rect.size.height * 3
					  kScreenHeight
					  );
}

- (void)goRight{
	switch(self.status){
		case kShooterStatusGoRight:
		{
			float x = self.mainLayer.position.x;
			x += kShooterStep;
			if(x > kShooterRightMost){
				x = kShooterRightMost;
			}
			self.mainLayer.position = CGPointMake(x, self.mainLayer.position.y);
		}
			break;
		case kShooterStatusEatLeft1:
		case kShooterStatusEatLeft2:
		case kShooterStatusEatRight1:
		case kShooterStatusEatRight2:
			// 移動できない
			[self processEat];
			break;
		default:
		self.status = kShooterStatusGoRight;
			break;
	}
}

- (void)goLeft{
	switch(self.status){
		case kShooterStatusGoLeft:
		{
			float x = self.mainLayer.position.x;
			x -= kShooterStep;
			if(x < kShooterLeftMost){
				x = kShooterLeftMost;
			}
			self.mainLayer.position = CGPointMake(x, self.mainLayer.position.y);
		}
			break;
		case kShooterStatusEatLeft1:
		case kShooterStatusEatLeft2:
		case kShooterStatusEatRight1:
		case kShooterStatusEatRight2:
			// 移動できない
			[self processEat];
			break;
		default:
			self.status = kShooterStatusGoLeft;
			break;
	}
}

// 発射の入力があった
// アニメーション。
// 発射可能な状態でない場合、FALSEを返す。
- (BOOL)fire{
	BOOL ret = TRUE;
	switch(self.status){
		case kShooterStatusGoLeft:
		case kShooterStatusGetLeft:
			self.status = kShooterStatusFireLeft;
			self.stateCountdown = 10;
			break;
		case kShooterStatusGoRight:
		case kShooterStatusGetRight:
			self.status = kShooterStatusFireRight;
			self.stateCountdown = 10;
			break;
		case kShooterStatusFireRight:
		case kShooterStatusFireLeft:
			self.stateCountdown = 10;
			break;
		case kShooterStatusEatLeft1:
		case kShooterStatusEatLeft2:
		case kShooterStatusEatRight1:
		case kShooterStatusEatRight2:
			[self processEat];
			ret = NO;
			break;
		default:
			break;
	}
	return ret;
}

// アイテムを取得した
// アイテム取得のアニメーションをする
- (void)get{
	switch(self.status){
		case kShooterStatusGoLeft:
			self.status = kShooterStatusGetLeft;
			self.stateCountdown = 10;
			break;
		case kShooterStatusGoRight:
			self.status = kShooterStatusGetRight;
			self.stateCountdown = 10;
			break;
		default:
			break;
	}
	return;
}

// ケーキをとった＝食べている状態へ
-(void)eat{
	switch(self.status){
		case kShooterStatusGoLeft:
		case kShooterStatusGetLeft:
		case kShooterStatusFireLeft:
			self.status = kShooterStatusEatLeft1;
			self.stateCountdown = kShooterEatFrames;
			self.eatCountdown = self.eatSpan;
			break;
		case kShooterStatusGoRight:
		case kShooterStatusGetRight:
		case kShooterStatusFireRight:
			self.status = kShooterStatusEatRight1;
			self.stateCountdown = kShooterEatFrames;
			self.eatCountdown = self.eatSpan;
			break;
		default:
			break;
	}
	return;
}

// 何も入力がない状態での時間経過
- (void)tick{
	switch(self.status){
		case kShooterStatusFireLeft:
		case kShooterStatusGetLeft:
			if(--self.stateCountdown <= 0){
				self.status = kShooterStatusGoLeft;
			}
			break;
		case kShooterStatusFireRight:
		case kShooterStatusGetRight:
			if(--self.stateCountdown <= 0){
				self.status = kShooterStatusGoRight;
			}
			break;
		case kShooterStatusEatLeft1:
		case kShooterStatusEatLeft2:
		case kShooterStatusEatRight1:
		case kShooterStatusEatRight2:
			[self processEat];
			break;
	}
}

- (void)processEat{
	switch(self.status){
		case kShooterStatusEatLeft1:
			if(--self.eatCountdown <= 0){
				self.status = kShooterStatusGoLeft;
			}
			if(--self.stateCountdown <= 0){
				self.status = kShooterStatusEatLeft2;
				self.stateCountdown = kShooterEatFrames;
			}
			break;
		case kShooterStatusEatLeft2:
			if(--self.eatCountdown <= 0){
				self.status = kShooterStatusGoLeft;
			}
			if(--self.stateCountdown <= 0){
				self.status = kShooterStatusEatLeft1;
				self.stateCountdown = kShooterEatFrames;
			}
			break;
		case kShooterStatusEatRight1:
			if(--self.eatCountdown <= 0){
				self.status = kShooterStatusGoRight;
			}
			if(--self.stateCountdown <= 0){
				self.status = kShooterStatusEatRight2;
				self.stateCountdown = kShooterEatFrames;
			}
			break;
		case kShooterStatusEatRight2:
			if(--self.eatCountdown <= 0){
				self.status = kShooterStatusGoRight;
			}
			if(--self.stateCountdown <= 0){
				self.status = kShooterStatusEatRight1;
				self.stateCountdown = kShooterEatFrames;
			}
			break;
	}
}

- (CGPoint)position{
	return self.mainLayer.position;
}

- (CGRect)hitRect{
	return self.mainLayer.frame;
}

@end
