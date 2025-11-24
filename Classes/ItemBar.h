//
//  ItemBar.h
//  Attack
//
//  Created by minidam on 11/05/07.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <QuartzCore/QuartzCore.h>
#import "Item.h"
#import "DigitalNumber.h"
#import "ConvertAnimation.h"

@interface ItemBar : NSObject {
@private
	CALayer* mainLayer_;
	CALayer* curryLayer_;
	NSInteger shots_;
	DigitalNumber* shotNumber_;
	NSMutableArray* items_;
	NSMutableArray* reqItems_;
	NSMutableArray* itemNumers_;
	float convertTime_;
	NSMutableArray* convertAnimations_;
}

@property(assign) NSInteger shots;	// 弾の残数
@property(assign) NSInteger curry;	// shotsの別名
@property(assign) NSInteger onion;	// タマネギの残数
@property(assign) NSInteger carrot;	// 人参の残数
@property(assign) NSInteger potato; //じゃがいもの残数
@property(assign) NSInteger beaf;   // にくの残数
@property(assign) NSInteger reqOnion;	// 必要なたまねぎの数
@property(assign) NSInteger reqCarrot;	// 必要なにんじんの数
@property(assign) NSInteger reqPotato;  // 必要なじゃがいもの数
@property(assign) NSInteger reqBeaf;	// 必要な肉の数
@property(assign) float convertTime;	// アイテムがカレーになるまでの時間

- (id)initWithLayer: (CALayer*)layer;
- (NSInteger)item: (enum ItemType)itemType;
- (void)setItem: (enum ItemType)itemType value: (NSInteger)value;
- (void)addItem: (enum ItemType)itemType;
- (void)checkConvertToCurry;
- (BOOL)useShot;
- (void)reset;
- (void)tick;

@end
