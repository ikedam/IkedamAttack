//
//  ItemGenerator.h
//  Attack
//
//  Created by minidam on 11/05/15.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "Item.h"
#import "ItemBar.h"

@protocol ItemGenerator

- (enum ItemType)getNextItem;

@property(retain) ItemBar* itemBar;


@end
