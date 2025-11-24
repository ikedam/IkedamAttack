//
//  BaseItemGenerator.h
//  Attack
//
//  Created by minidam on 11/05/15.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "ItemGenerator.h"

@interface BaseItemGenerator : NSObject<ItemGenerator>{
@private
	ItemBar* itemBar_;
	NSInteger occurWeight_;
	NSInteger currentWeight_;
	NSInteger maxItem_;
	NSInteger onionScale_;
	NSInteger carrotScale_;
	NSInteger potatoScale_;
	NSInteger beafScale_;
	NSInteger cakeRatio_;
}

@property(assign) NSInteger occurWeight;	// アイテム出現間隔を決めるパラメータ
@property(assign) NSInteger maxItem;	// アイテムの最大数
@property(assign) NSInteger onionScale;	// タマネギの出やすさ（相対）
@property(assign) NSInteger carrotScale;	// 人参の出やすさ（相対）
@property(assign) NSInteger potatoScale;	// じゃがいもの出やすさ（相対）
@property(assign) NSInteger beafScale;	// にくの出やすさ（相対）
@property(assign) NSInteger cakeRatio;	// ケーキが出てきる割合(X分の1)

@end
