//
//  DigitalNumber.h
//  Attack
//
//  Created by minidam on 11/05/07.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <QuartzCore/QuartzCore.h>

@interface DigitalNumber : NSObject {
@private
	NSArray* images_;
	int width_;
	int height_;
	int gap_;
	int figures_;
	CALayer* layer_;
	
	NSMutableArray* figureLayers_;
	
	NSInteger value_;
}

@property(retain,readonly) CALayer* layer;	// 数字が表示されるレイヤ
@property(assign) NSInteger value;	// 表示する/されている値

- (id)initWithImages: (NSArray*)images width: (int)width height: (int)height gap: (int)gap figures: (int)figures;


@end
