//
//  CALayer+Image.m
//  Attack
//
//  Created by minidam on 11/05/28.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import "CALayer+Image.h"


@implementation CALayer (Image)

+ (CALayer*)layerImageNamed:(NSString *)imageNamed{
	CALayer* layer = [CALayer layer];
	UIImage* image = [UIImage imageNamed: imageNamed];
	layer.contents = (id)image.CGImage;
	layer.frame = CGRectMake(
							 0,
							 0,
							 image.size.width,
							 image.size.height
							 );
	return layer;
}

@end
