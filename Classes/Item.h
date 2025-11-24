//
//  Item.h
//  Attack
//
//  Created by minidam on 11/05/07.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <QuartzCore/QuartzCore.h>

enum ItemStatus {
	kItemStatusUnknown,
	kItemStatusRunning,
	kItemStatusRunout,
};

// Item, ItemBarはこの数値の並びに依存した実装をしている。
enum ItemType {
	kItemTypeNone = 0,
	kItemTypeOnion = 1,
	kItemTypeCarrot = 2,
	kItemTypePotato = 3,
	kItemTypeBeaf = 4,
	kItemTypeCake = 5,
};

struct ItemTypeInfo{
	int width;
	int height;
	NSString* imageName;
};

@interface Item : NSObject {
@private
	enum ItemType itemType_;
	CALayer* mainLayer_;
	enum ItemStatus status_;
}

@property(readonly) enum ItemType itemType;
@property(readonly) enum ItemStatus status;

- (id)initWithLayer: (CALayer*)layer itemType: (enum ItemType)itemType;
- (void)ascend;
- (CGRect)hitRect;

@end
