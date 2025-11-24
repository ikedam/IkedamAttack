//
//  ItemBar.m
//  Attack
//
//  Created by minidam on 11/05/07.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import "Constatns.h"
#import "ItemBar.h"

@interface ItemBar();

@property(retain) CALayer* mainLayer;	// 描画に使用するレイヤ
@property(retain) CALayer* curryLayer;	// カレー(の画像表示） 

@property(retain) DigitalNumber* shotNumber;	// 弾の残数の表示
@property(retain) NSMutableArray* items;	// アイテムの取得数
@property(retain) NSMutableArray* itemNumbers;	// アイテム数の表示
@property(retain) NSMutableArray* reqItems;	// アイテムの必要数
@property(retain) NSMutableArray* convertAnimations;	// 変換アニメーションのリスト

- (void)buildLayers;
- (void)initItems;
- (void)addImage:(NSString *)imageName x:(int)x y:(int)y;
- (CALayer*)addImageLayer:(NSString *)imageName x:(int)x y:(int)y;
- (CALayer*)addItemLayer: (enum ItemType)itemType;
- (NSInteger)reqItem: (enum ItemType)itemType;
- (void)setReqItem: (enum ItemType)type value: (NSInteger)req;
- (void)convertToCurry;

@end


@implementation ItemBar

@synthesize mainLayer=mainLayer_;
@synthesize curryLayer=curryLayer_;
@synthesize shots=shots_;
@synthesize shotNumber=shotNumber_;
@synthesize items=items_;
@synthesize itemNumbers=itemNumbers_;
@synthesize reqItems=reqItems_;
@synthesize convertTime=convertTime_;
@synthesize convertAnimations=convertAnimations_;

- (void)setCurry:(NSInteger)curry{
	self.shots = curry;
}

- (NSInteger)curry{
	return self.shots;
}

- (void)setOnion:(NSInteger)onion{
	[self setItem: kItemTypeOnion value: onion];
}

- (NSInteger)onion{
	return [self item: kItemTypeOnion];
}

- (void)setCarrot:(NSInteger)carrot{
	[self setItem: kItemTypeCarrot value: carrot];
}

- (NSInteger)carrot{
	return [self item: kItemTypeCarrot];
}

- (void)setPotato:(NSInteger)potato{
	[self setItem: kItemTypePotato value: potato];
}

- (NSInteger)potato{
	return [self item: kItemTypePotato];
}

- (void)setBeaf:(NSInteger)beaf{
	[self setItem: kItemTypeBeaf value: beaf];
}

- (NSInteger)beaf{
	return [self item: kItemTypeBeaf];
}

- (void)setReqOnion:(NSInteger)onion{
	[self setReqItem: kItemTypeOnion value: onion];
}

- (NSInteger)reqOnion{
	return [self reqItem: kItemTypeOnion];
}

- (void)setReqCarrot:(NSInteger)carrot{
	[self setReqItem: kItemTypeCarrot value: carrot];
}

- (NSInteger)reqCarrot{
	return [self reqItem: kItemTypeCarrot];
}

- (void)setReqPotato:(NSInteger)potato{
	[self setReqItem: kItemTypePotato value: potato];
}

- (NSInteger)reqPotato{
	return [self reqItem: kItemTypePotato];
}

- (void)setReqBeaf:(NSInteger)beaf{
	[self setReqItem: kItemTypeBeaf value: beaf];
}

- (NSInteger)reqBeaf{
	return [self reqItem: kItemTypeBeaf];
}



- (id)initWithLayer: (CALayer*)layer{
	if((self = [self init]) != nil){
		self.mainLayer = layer;
		self.items = [NSMutableArray arrayWithCapacity: 5];
		self.itemNumbers = [NSMutableArray arrayWithCapacity: 5];
		self.reqItems = [NSMutableArray arrayWithCapacity: 5];
		self.convertAnimations = [NSMutableArray arrayWithCapacity: 0];
		[self initItems];
		[self buildLayers];
		[self reset];
	}
	return self;
}

- (void)dealloc{
	self.curryLayer = nil;
	self.mainLayer = nil;
	self.items = nil;
	self.reqItems = nil;
	self.itemNumbers = nil;
	self.shotNumber = nil;
	self.convertAnimations = nil;
	[super dealloc];
}

- (void)initItems{
	[self.items removeAllObjects];
	[self.items addObject: [NSNull null]];	// 空埋め
	[self.items addObject: [NSNumber numberWithInteger: 0]]; // kItemOnion
	[self.items addObject: [NSNumber numberWithInteger: 0]]; // kItemCarrot
	[self.items addObject: [NSNumber numberWithInteger: 0]]; // kItemPotato
	[self.items addObject: [NSNumber numberWithInteger: 0]]; // kItemBeaf
	
	[self.reqItems removeAllObjects];
	[self.reqItems addObject: [NSNull null]];	// 空埋め
	[self.reqItems addObject: [NSNumber numberWithInteger: 1]]; // kItemOnion
	[self.reqItems addObject: [NSNumber numberWithInteger: 1]]; // kItemCarrot
	[self.reqItems addObject: [NSNumber numberWithInteger: 1]]; // kItemPotato
	[self.reqItems addObject: [NSNumber numberWithInteger: 1]]; // kItemBeaf
}

// 表示部分の初期化
- (void)buildLayers{
	// カレー
	self.curryLayer = [self addImageLayer: @"curry.png" x: 5   y: 12];
	
	// x
	[self addImage: @"x.png"           x: 52  y: 12];
	
	[self addItemLayer: kItemTypeOnion];
	[self addItemLayer: kItemTypeCarrot];
	[self addItemLayer: kItemTypePotato];
	[self addItemLayer: kItemTypeBeaf];
	
	
	// カレー数字
	NSMutableArray* numArray = [NSMutableArray arrayWithCapacity: 10];
	for(int i = 0; i < 10; ++i){
		[numArray addObject: [UIImage imageNamed: [NSString stringWithFormat: @"num%d.png", i]]];
	}
	self.shotNumber = [[[DigitalNumber alloc] initWithImages: numArray
													   width: 13
													  height: 21
														 gap:  2
													 figures:  2
						] autorelease];
	[self.mainLayer addSublayer: self.shotNumber.layer];
	self.shotNumber.layer.position = CGPointMake(72, 9);
	
	// アイテム数値
	NSMutableArray* numSmallArray = [NSMutableArray arrayWithCapacity: 10];
	for(int i = 0; i < 10; ++i){
		[numSmallArray addObject: [UIImage imageNamed: [NSString stringWithFormat: @"num_small%d.png", i]]];
	}
	
	DigitalNumber* digitalNumber;
	[self.itemNumbers removeAllObjects];
	[self.itemNumbers addObject: [NSNull null]];	// 空埋め
	// たまねぎ数字
	digitalNumber = [[[DigitalNumber alloc] initWithImages: numSmallArray
													 width: 11
													height: 17
													   gap: 1
												   figures: 2
					  ] autorelease];
	
	[self.itemNumbers addObject: digitalNumber];
	[self.mainLayer addSublayer: digitalNumber.layer];
	digitalNumber.layer.position = CGPointMake(132, 16);
	
	// にんじん数字
	digitalNumber = [[[DigitalNumber alloc] initWithImages: numSmallArray
													 width: 11
													height: 17
													   gap: 1
												   figures: 2
					  ] autorelease];
	
	[self.itemNumbers addObject: digitalNumber];
	[self.mainLayer addSublayer: digitalNumber.layer];
	digitalNumber.layer.position = CGPointMake(182, 16);
	
	// じゃがいも数字
	digitalNumber = [[[DigitalNumber alloc] initWithImages: numSmallArray
													 width: 11
													height: 17
													   gap: 1
												   figures: 2
					  ] autorelease];
	
	[self.itemNumbers addObject: digitalNumber];
	[self.mainLayer addSublayer: digitalNumber.layer];
	digitalNumber.layer.position = CGPointMake(232, 16);
	
	// にく数字
	digitalNumber = [[[DigitalNumber alloc] initWithImages: numSmallArray
													 width: 11
													height: 17
													   gap: 1
												   figures: 2
					  ] autorelease];
	
	[self.itemNumbers addObject: digitalNumber];
	[self.mainLayer addSublayer: digitalNumber.layer];
	digitalNumber.layer.position = CGPointMake(282, 16);
	
}

// 値の初期化
- (void)reset{
	self.shots = 0;
	self.convertTime = 0.5;
	[self setItem: kItemTypeOnion value: 0];
	[self setItem: kItemTypeCarrot value: 0];
	[self setItem: kItemTypePotato value: 0];
	[self setItem: kItemTypeBeaf value: 0];
	
	[self setReqItem: kItemTypeOnion value: 1];
	[self setReqItem: kItemTypeCarrot value: 1];
	[self setReqItem: kItemTypePotato value: 1];
	[self setReqItem: kItemTypeBeaf value: 1];
	
	// アニメーションを除去
	for(ConvertAnimation* animation in self.convertAnimations){
		[animation removeLayers];
	}
	[self.convertAnimations removeAllObjects];
}

// レイヤー上に画像を表示
// 実際には単にレイヤを配置するだけだが・・・
// 将来的には別の実装もあり。
- (void)addImage: (NSString*)imageName
			   x: (int)x
			   y: (int)y{
	[self addImageLayer: imageName x: x y: y];
}

// レイヤー上に画像レイヤを表示
// 実際には単にレイヤを配置するだけだが・・・
- (CALayer*)addImageLayer: (NSString*)imageName
						x: (int)x
						y: (int)y{
	CALayer* layer = [CALayer layer];
	layer.anchorPoint = CGPointMake(0, 0);
	UIImage* image = [UIImage imageNamed: imageName];
	layer.contents = (id)image.CGImage;
	layer.frame = CGRectMake(
							 x,
							 y,
							 image.size.width,
							 image.size.height
							 );
	[self.mainLayer addSublayer: layer];
	
	return layer;
}

- (CALayer*)addItemLayer:(enum ItemType)itemType{
	switch(itemType){
		case kItemTypeOnion:
			// たまねぎ
			return [self addImageLayer: @"onion_icon.png"  x: 122 y: 4];
		case kItemTypeCarrot:
			// にんじん
			return [self addImageLayer: @"carrot_icon.png" x: 176 y: 1];
		case kItemTypePotato:
			// じゃがいも
			return [self addImageLayer: @"potato_icon.png" x: 223 y: 5];
		case kItemTypeBeaf:
			// にく
			return [self addImageLayer: @"beaf_icon.png"   x: 271 y: 5];
	}
	return nil;
}

// 弾数の設定
- (void)setShots:(NSInteger)shots{
	shots_ = shots;
	self.shotNumber.value = shots;
}


// アイテム数の取得
- (NSInteger)item:(enum ItemType)itemType{
	NSNumber* obj = [self.items objectAtIndex: itemType];
	return [obj integerValue];
}

// アイテム数の設定
- (void)setItem: (enum ItemType)itemType value: (NSInteger)value{
	NSNumber* obj = [NSNumber numberWithInt: value];
	
	[self.items replaceObjectAtIndex: itemType withObject: obj];
	
	DigitalNumber* number = [self.itemNumbers objectAtIndex: itemType];
	number.value = value;
}

// アイテム数の取得
- (NSInteger)reqItem:(enum ItemType)itemType{
	NSNumber* obj = [self.reqItems objectAtIndex: itemType];
	return [obj integerValue];
}

// 必要アイテム数の設定
- (void)setReqItem: (enum ItemType)itemType value: (NSInteger)value{
	NSNumber* obj = [NSNumber numberWithInt: value];
	
	[self.reqItems replaceObjectAtIndex: itemType withObject: obj];
}

// 必要アイテムの設定
- (void)addItem: (enum ItemType)itemType{
	[self setItem: itemType value: [self item: itemType] + 1];
	
	[self checkConvertToCurry];
}
		   
// カレーを作れるかのチェック。
// カレーを作れる場合、その処理を行う。
- (void)checkConvertToCurry{
	while(YES){
		for(int i = kItemTypeOnion; i <= kItemTypeBeaf; ++i){
			if([self item: i] < [self reqItem: i]){
				return;
			}
		}
		for(int i = kItemTypeOnion; i <= kItemTypeBeaf; ++i){
			[self setItem: i value: [self item: i] - [self reqItem: i]];
		}
		
		[self convertToCurry];
	}
}

- (void)convertToCurry{
	//　レイヤーの追加
	NSArray* layers = [NSArray arrayWithObjects:
					   [self addItemLayer: kItemTypeOnion],
					   [self addItemLayer: kItemTypeCarrot],
					   [self addItemLayer: kItemTypePotato],
					   [self addItemLayer: kItemTypeBeaf],
					   nil
					   ];
	// 半透明に
	for(CALayer* layer in layers){
		layer.opacity = 0.5;
	}
	
	// 移動させる
	ConvertAnimation* animation = [[[ConvertAnimation alloc] init] autorelease];
	animation.frames = (NSInteger)(self.convertTime / kMainTick);
	for(CALayer* layer in layers){
		// 中心点をカレーに移動させる。
		// 左上の点を基準にしているので、その分の差分処理が必要。
		CGFloat toX = self.curryLayer.position.x
			+ (self.curryLayer.frame.size.width - layer.frame.size.width) / 2;
		CGFloat toY = self.curryLayer.position.y
			+ (self.curryLayer.frame.size.height - layer.frame.size.height) / 2;
		[animation addAnimation: layer moveTo: CGPointMake(toX, toY)];
	}
	[self.convertAnimations addObject: animation];
}

// カレーを消費
// 残りがない場合はNOを返す
- (BOOL)useShot{
	if(self.shots <= 0){
		return NO;
	}
	self.shots -= 1;
	return YES;
}

// アニメーション処理の実行
- (void)tick{
	NSMutableArray* removeConvertAnimations = [NSMutableArray arrayWithCapacity: 0];
	for(ConvertAnimation* animation in self.convertAnimations){
		if(![animation tick]){
			[removeConvertAnimations addObject: animation];
			self.shots += 1;
		}
	}
	for(ConvertAnimation* animation in removeConvertAnimations){
		[self.convertAnimations removeObject: animation];
		[animation removeLayers];
	}
}

@end
