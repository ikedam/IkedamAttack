//
//  ConvertAnimateIcon.m
//  Attack
//
//  Created by minidam on 11/05/22.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import "ConvertAnimateIcon.h"


@implementation ConvertAnimateIcon

@synthesize initPos=initPos_;
@synthesize destPos=destPos_;
@synthesize layer=layer_;

-(void)dealloc{
	self.layer = nil;
	[super dealloc];
}

@end
