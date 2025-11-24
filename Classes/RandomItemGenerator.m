//
//  RandomItemGenerator.m
//  Attack
//
//  Created by minidam on 11/05/15.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import "RandomItemGenerator.h"


@implementation RandomItemGenerator

// 次のアイテム
// 出現判定も兼ねる。
- (enum ItemType)getNextItem{
	if((arc4random() % self.occurWeight) != 0){
		// 出現しない
		return kItemTypeNone;
	}
	
	// ケーキは出てくるか？
	if(self.cakeRatio != 0 && (arc4random() % self.cakeRatio) == 0){
		return kItemTypeCake;
	}
	
	NSArray* itemList = [NSArray arrayWithObjects:
						 [NSNumber numberWithInt: kItemTypeOnion],
						 [NSNumber numberWithInt: kItemTypeCarrot],
						 [NSNumber numberWithInt: kItemTypePotato],
						 [NSNumber numberWithInt: kItemTypeBeaf],
						 nil
						 ];
	int index = arc4random() % [itemList count];
	NSNumber* item = [itemList objectAtIndex: index];
	return [item intValue];
}


@end
