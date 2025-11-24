//
//  Shot.m
//  Attack
//
//  Created by minidam on 11/05/04.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import "Shot.h"
#import "Constatns.h"

@interface Shot ();

@property(retain) CALayer* mainLayer;
@property(assign) enum ShotStatus status;

- (void)buildLayers;
- (CALayer*)addLayerImage:(NSString *)imageName x:(int)x y:(int)y;

@end


@implementation Shot

@synthesize mainLayer=mainLayer_;
@synthesize status=status_;
@synthesize slide=slide_;

- (id)initWithLayer: (CALayer*)layer x: (int)x y: (int)y{
	if((self = [self init]) != nil){
		self.status = kShotStatusRunning;
		[self buildLayers];
		[layer addSublayer: self.mainLayer];
		self.mainLayer.position = CGPointMake(x, y);
	}
	return self;
}

- (void)dealloc{
	[self.mainLayer removeFromSuperlayer];
	self.mainLayer = nil;
	[super dealloc];
}

- (void)buildLayers{
	self.mainLayer = [CALayer layer];
	self.mainLayer.anchorPoint = CGPointMake(0, 0);
	self.mainLayer.frame = CGRectMake(
									  0,
									  0,
									  kShotWidth,
									  kShotHeight
									  );
	[self addLayerImage: @"curry.png"
					  x: -10
					  y: 0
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
	[self.mainLayer addSublayer: layer];
	
	return layer;
}

- (void)ascend{
	if(self.status != kShotStatusRunning){
		return;
	}
	
	// 反射処理
	if(self.slide < 0){
		if(self.mainLayer.position.x + self.slide < kShotLeftMost){
			self.slide = -self.slide;
		}
	}else if(self.slide > 0){
		if(kShotRightMost < self.mainLayer.position.x + self.slide){
			self.slide = -self.slide;
		}
	}
	float x = self.mainLayer.position.x + self.slide;
	float y = self.mainLayer.position.y - kShotStep;
	self.mainLayer.position = CGPointMake(x, y);
	
	if(self.mainLayer.position.y <= kShotTopMost){
		self.status = kShotStatusRunout;
	}
}

- (CGRect)hitRect{
	return self.mainLayer.frame;
}

- (CGPoint)position{
	return self.mainLayer.position;
}

@end
