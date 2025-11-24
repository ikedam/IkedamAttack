//
//  ConvertAnimation.m
//  Attack
//
//  Created by minidam on 11/05/22.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import "ConvertAnimation.h"

@interface ConvertAnimation ()

@property(assign) NSInteger currentFrame;
@property(retain) NSMutableArray* icons;

@end

@implementation ConvertAnimation

@synthesize frames=frames_;
@synthesize currentFrame=currentFrame_;
@synthesize icons=icons_;

-(id)init{
	if((self = [super init]) != nil){
		self.icons = [NSMutableArray arrayWithCapacity: 0];
	}
	return self;
}

-(void)dealloc{
	[self removeLayers];
	self.icons = nil;
	[super dealloc];
}

-(void)addAnimation:(CALayer *)layer moveTo:(CGPoint)destPos{
	ConvertAnimateIcon* icon = [[[ConvertAnimateIcon alloc] init] autorelease];
	icon.layer = layer;
	icon.destPos = destPos;
	icon.initPos = icon.layer.position;
	
	[self.icons addObject: icon];
}

-(void)removeLayers{
	for(ConvertAnimateIcon* icon in self.icons){
		[icon.layer removeFromSuperlayer];
	}
	[self.icons removeAllObjects];
}

-(BOOL)tick{
	if(++self.currentFrame > self.frames){
		return NO;
	}
	for(ConvertAnimateIcon* icon in self.icons){
		float x = icon.initPos.x * (self.frames - self.currentFrame) / self.frames
			+ icon.destPos.x * self.currentFrame / self.frames;
		float y = icon.initPos.y * (self.frames - self.currentFrame) / self.frames
			+ icon.destPos.y * self.currentFrame / self.frames;
		icon.layer.position = CGPointMake(x, y);
	}
	return YES;
}

@end
