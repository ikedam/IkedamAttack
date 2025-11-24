//
//  Item.m
//  Attack
//
//  Created by minidam on 11/05/07.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import "Item.h"
#import "Constatns.h"

@interface Item();

@property(assign) enum ItemType itemType;
@property(retain) CALayer* mainLayer;
@property(assign) enum ItemStatus status;

- (void)buildLayers;
- (CALayer*)addLayerImage:(NSString *)imageName x:(int)x y:(int)y;

@end


@implementation Item

@synthesize itemType=itemType_;
@synthesize mainLayer=mainLayer_;
@synthesize status=status_;

struct ItemTypeInfo itemTypeInfo[] = {
	{0, 0, @""},
	{33, 33, @"onion.png"},
	{22, 42, @"carrot.png"},
	{30, 30, @"potato.png"},
	{34, 29, @"beaf.png"},
	{33, 27, @"cake.png"},
};

- (id)initWithLayer: (CALayer*)layer itemType: (enum ItemType)itemType{
	if((self = [self init]) != nil){
		self.status = kItemStatusRunning;
		self.itemType = itemType;
		[self buildLayers];
		[layer addSublayer: self.mainLayer];
		int width = (layer.frame.size.width - self.mainLayer.frame.size.width);
		self.mainLayer.position = CGPointMake(arc4random() % width, kItemTop);
	}
	return self;
}

- (void)dealloc{
	[self.mainLayer removeFromSuperlayer];
	self.mainLayer = nil;
	[super dealloc];
}

- (void)buildLayers{
	struct ItemTypeInfo* info = &itemTypeInfo[self.itemType];
	self.mainLayer = [CALayer layer];
	self.mainLayer.anchorPoint = CGPointMake(0, 0);
	self.mainLayer.frame = CGRectMake(
									  0,
									  0,
									  info->width,
									  info->height
									  );
	[self addLayerImage: info->imageName
					  x: 0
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
	if(self.status != kItemStatusRunning){
		return;
	}
	self.mainLayer.position = CGPointMake(
										  self.mainLayer.position.x,
										  self.mainLayer.position.y + kItemStep
										  );
	
	if(self.mainLayer.position.y > kItemBottomMost){
		self.status = kItemStatusRunout;
	}
}

- (CGRect)hitRect{
	return self.mainLayer.frame;
}



@end
