//
//  Enemy.m
//  Attack
//
//  Created by minidam on 11/04/17.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import "Enemy.h"
#import "Constatns.h"

@interface Enemy ();
@property(retain) CALayer* mainLayer;
@property(retain) CALayer* step1Layer;
@property(retain) CALayer* step2Layer;
@property enum EnemyStatus status;
@property(assign) NSInteger phase;

- (void)buildLayers;
- (void)toggleStatus;

@end


@implementation Enemy

@synthesize nextEnemy=nextEnemy_;
@synthesize priorEnemy=priorEnemy_;
@synthesize mainLayer=mainLayer_;
@synthesize step1Layer=step1Layer_;
@synthesize step2Layer=step2Layer_;
@synthesize status=status_;
@synthesize hits=hits_;
@synthesize phase=phase_;
@synthesize showSpan=showSpan_;
@synthesize hideSpan=hideSpan_;


- (id)initWithLayer: (CALayer*)layer x: (int)x y: (int)y{
	if((self = [self init]) != nil){
		self.hits = 1;
		self.nextEnemy = self;
		self.priorEnemy = self;
		[self buildLayers];
		self.status = kEnemyStatusStep1;
		[layer addSublayer: self.mainLayer];
		self.mainLayer.position = CGPointMake(x, y);
	}
	return self;
}

- (void)dealloc{
	[self.mainLayer removeFromSuperlayer];
	self.nextEnemy = nil;
	self.priorEnemy = nil;
	self.mainLayer = nil;
	self.step1Layer = nil;
	self.step2Layer = nil;
	[super dealloc];
}

// レイヤ、画像データの作成
- (void)buildLayers{
	self.mainLayer = [CALayer layer];
	self.mainLayer.anchorPoint = CGPointMake(0, 0);
	self.mainLayer.frame = CGRectMake(
									  0,
									  0,
									  kEnemyWidth,
									  kEnemyHeight
									  );
	{
		self.step1Layer = [CALayer layer];
		self.step1Layer.anchorPoint = CGPointMake(0, 0);
		UIImage* image = [UIImage imageNamed: @"ikedam1.png"];
		self.step1Layer.contents = (id)image.CGImage;
		self.step1Layer.frame = CGRectMake(
										   0,
										   1,
										   image.size.width,
										   image.size.height
										   );
		self.step1Layer.hidden = YES;
		[self.mainLayer addSublayer: self.step1Layer];
	}
	
	{
		self.step2Layer = [CALayer layer];
		self.step2Layer.anchorPoint = CGPointMake(0, 0);
		UIImage* image = [UIImage imageNamed: @"ikedam2.png"];
		self.step2Layer.contents = (id)image.CGImage;
		self.step2Layer.frame = CGRectMake(
										   0,
										   1,
										   image.size.width,
										   image.size.height
										   );
		self.step2Layer.hidden = YES;
		[self.mainLayer addSublayer: self.step2Layer];
	}
}

// 表示状態の変更
- (void)setStatus: (enum EnemyStatus)newStatus{
	enum EnemyStatus oldStatus = self.status;
	
	if(oldStatus == newStatus){
		return;
	}
	
	switch(newStatus){
		case kEnemyStatusStep1:
			self.step1Layer.hidden = NO;
			break;
		case kEnemyStatusStep2:
			self.step2Layer.hidden = NO;
			break;
	}
	
	switch(oldStatus){
		case kEnemyStatusStep1:
			self.step1Layer.hidden = YES;
			break;
		case kEnemyStatusStep2:
			self.step2Layer.hidden = YES;
			break;
	}
	
	status_ = newStatus;
}

- (void)insertPriorEnemy: (Enemy*)newPriorEnemy{
	// last <- newPriorEnemy -> self
	newPriorEnemy.priorEnemy = self.priorEnemy;
	newPriorEnemy.nextEnemy = self;
	
	// last <-> newPriorEnemy -> self
	self.priorEnemy.nextEnemy = newPriorEnemy;
	
	// last <-> newPriorEnemy <-> self
	self.priorEnemy = newPriorEnemy;
}

- (void)toggleStatus{
	switch(self.status){
		case kEnemyStatusStep1:
			if(++self.phase > self.showSpan && self.hideSpan > 0){
				self.status = kEnemyStatusHideStep2;
				self.phase = 0;
			}else{
				self.status = kEnemyStatusStep2;
			}
			break;
		case kEnemyStatusStep2:
			if(++self.phase > self.showSpan && self.hideSpan > 0){
				self.status = kEnemyStatusHideStep1;
				self.phase = 0;
			}else{
				self.status = kEnemyStatusStep1;
			}
			break;
		case kEnemyStatusHideStep1:
			if(++self.phase > self.hideSpan){
				self.status = kEnemyStatusStep2;
				self.phase = 0;
			}else{
				self.status = kEnemyStatusHideStep2;
			}
			break;
		case kEnemyStatusHideStep2:
			if(++self.phase > self.hideSpan){
				self.status = kEnemyStatusStep1;
				self.phase = 0;
			}else{
				self.status = kEnemyStatusHideStep1;
			}
			break;
	}
}

- (BOOL)stepLeft{
	[self toggleStatus];
	self.mainLayer.position = CGPointMake(
										  self.mainLayer.position.x - kEnemyStep,
										  self.mainLayer.position.y
										  );
	
	return (self.mainLayer.position.x <= kEnemyLeftMost);
}

- (BOOL)stepRight{
	[self toggleStatus];
	self.mainLayer.position = CGPointMake(
										  self.mainLayer.position.x + kEnemyStep,
										  self.mainLayer.position.y
										  );
	
	return (self.mainLayer.position.x >= kEnemyRightMost);
}

- (BOOL)stepDown{
	[self toggleStatus];
	self.mainLayer.position = CGPointMake(
										  self.mainLayer.position.x,
										  self.mainLayer.position.y + kEnemyDownStep
										  );
	
	return (self.mainLayer.position.y >= kEnemyDownMost);
}

- (CGRect)hitRect{
	if(self.status == kEnemyStatusHideStep1 || self.status == kEnemyStatusHideStep2){
		// 隠れてるからあたらない！
		return CGRectZero;
	}
	return self.mainLayer.frame;
}

- (void)remove{
	self.priorEnemy.nextEnemy = self.nextEnemy;
	self.nextEnemy.priorEnemy = self.priorEnemy;
	[self.mainLayer removeFromSuperlayer];
}

- (CGPoint)position{
	return self.mainLayer.position;
}

@end
