//
//  BaseItemGenerator.m
//  Attack
//
//  Created by minidam on 11/05/15.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import "BaseItemGenerator.h"

@interface BaseItemGenerator ();

@property NSInteger currentWeight;

@end



@implementation BaseItemGenerator

@synthesize itemBar=itemBar_;
@synthesize occurWeight=occurWeight_;
@synthesize currentWeight=currentWeight_;
@synthesize maxItem=maxItem_;
@synthesize onionScale=onionScale_;
@synthesize carrotScale=carrotScale_;
@synthesize potatoScale=potatoScale_;
@synthesize beafScale=beafScale_;
@synthesize cakeRatio=cakeRatio_;

- (id)init{
	if((self = [super init]) != nil){
		self.occurWeight = 100;
		self.maxItem = 4;
		self.onionScale = 1;
		self.carrotScale = 1;
		self.potatoScale = 1;
		self.beafScale = 1;
		self.cakeRatio = 0;
	}
	return self;
}

- (void)dealloc{
	self.itemBar = nil;
	[super dealloc];
}

- (void)setOccurWeight:(NSInteger)occurWeight{
	occurWeight_ = occurWeight;
	self.currentWeight = occurWeight;
}

// 次のアイテム
// 出現判定も兼ねる。
// ここはあとで改善の余地がある。
- (enum ItemType)getNextItem{
	if(self.currentWeight > 0 && (arc4random() % self.currentWeight) != 0){
		// 出現しない
		--self.currentWeight;
		return kItemTypeNone;
	}
	self.currentWeight = self.occurWeight;
	
	// ケーキは出てくるか？
	if(self.cakeRatio != 0 && (arc4random() % self.cakeRatio) == 0){
		return kItemTypeCake;
	}
	
	// 最大持ち数 - 持ち数　に比例して出現頻度が決まる
	// 最大持ち数個以上持っているアイテムは落ちてこない
	NSInteger onionWeight = (self.maxItem - [self.itemBar item: kItemTypeOnion]) * self.onionScale;
	if(onionWeight < 0)onionWeight = 0;
	NSInteger carrotWeight = (self.maxItem - [self.itemBar item: kItemTypeCarrot]) * self.carrotScale;
	if(carrotWeight < 0)carrotWeight = 0;
	NSInteger potatoWeight = (self.maxItem - [self.itemBar item: kItemTypePotato]) * self.potatoScale;
	if(potatoWeight < 0)potatoWeight = 0;
	NSInteger beafWeight = (self.maxItem - [self.itemBar item: kItemTypeBeaf]) * self.beafScale;
	if(beafWeight < 0)beafWeight = 0;
	
	NSInteger totalWeight = onionWeight + carrotWeight + potatoWeight + beafWeight;
	if(totalWeight == 0){
		totalWeight = 1;
	}
	NSInteger evaluate = arc4random() % totalWeight;
	
	evaluate -= onionWeight;
	if(evaluate < 0){
		return kItemTypeOnion;
	}
	evaluate -= carrotWeight;
	if(evaluate < 0){
		return kItemTypeCarrot;
	}
	evaluate -= potatoWeight;
	if(evaluate < 0){
		return kItemTypePotato;
	}
	evaluate -= beafWeight;
	if(evaluate < 0){
		return kItemTypeBeaf;
	}
	
	// Never reach...
	return kItemTypeNone;
}


@end
