//
//  ConvertAnimateIcon.h
//  Attack
//
//  Created by minidam on 11/05/22.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <QuartzCore/QuartzCore.h>


@interface ConvertAnimateIcon : NSObject {
@private
	CGPoint initPos_;
	CGPoint destPos_;
	CALayer* layer_;
}

@property(assign) CGPoint initPos;
@property(assign) CGPoint destPos;
@property(retain) CALayer* layer;

@end
