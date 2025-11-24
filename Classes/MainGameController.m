//
//  MainGameController.m
//  Attack
//
//  Created by minidam on 11/04/17.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import "MainGameController.h"
#import "EnemyLocator.h"
#import "CALayer+Image.h"

@interface MainGameController();

// Xib
@property(retain) UIView* view;	// 大本のビュー
@property(retain) UIView* canvasView;	// ゲームのメインビュー
@property(retain) UIView* scoreView;	// 点数の表示用ビュー
@property(retain) UIView* itemView;	// 取得アイテム表示用
@property(retain) UIView* bannerBaseView;	// 広告表示用
@property(retain) UIView* gameoverMenuView;	// メニュー(ゲームオーバ)
@property(retain) UIView* retryMenuView;	// メニュー(リトライ)
@property(retain) UIButton* menuButton;		// メニューボタン
@property(retain) UILabel* stageLabel;	// 話数表示
@property(retain) UILabel* titleLabel;	// タイトル表示

// 画面関係
@property(retain) CALayer* shooterLayer;	// 自機を配置するレイヤ
@property(retain) CALayer* shotLayer;	// 弾を配置するレイヤ
@property(retain) CALayer* enemyLayer;	// 敵を配置するレイヤ
@property(retain) CALayer* itemLayer;	// アイテムを配置するレイヤ
@property(retain) CALayer* stampLayer;	// クリアスタンプレイヤ

// 自機
@property(retain) Shooter* shooter;	// 自機を管理するオブジェクト

// 自弾
@property(retain) NSMutableArray* shotList;	// 弾のリスト

// 敵
@property(retain) NSMutableArray* enemyList;	// 敵のリスト
@property(assign) Enemy* headEnemy;	// 先頭の敵
@property(assign) Enemy* currentEnemy;	// 処理中の敵
@property(assign) enum EnemyActionStatus enemyStatus;	// 敵の状態(全体)

// 落下してくるアイテム
@property(retain) NSMutableArray* itemList;	// 落下中のアイテムのリスト
@property(retain) id<ItemGenerator> itemGenerator;

// 取得したアイテムの表示部
@property(retain) ItemBar* itemBar;

// 処理
@property(retain) NSTimer* tickTimer;	// ゲームタイマー
@property(retain) NSTimer* resetTimer;	// リセット処理タイマー
@property(assign) int touches;	// 現在の画面タッチの数
@property(assign) enum TouchStatus touchStatus;	// タッチの状態
@property(assign) int shooterCounter;
@property(assign) int shotCounter;
@property(assign) int enemyCounter;
@property(assign) int itemCounter;
@property(assign) NSInteger enemyWeight;
@property(assign) NSInteger shooterWeight;
@property(assign) NSInteger shotWeight;
@property(assign) NSInteger itemWeight;

@property(retain) Stage* stage;	// ステージ

- (void)initLayers;
- (void)initItemBarWithView:(UIView *)view;
- (void)initScoreBarWithView: (UIView*)view;
- (void)addEnemy: (Enemy*)enemy;
- (void)tick;
- (void)gameover: (BOOL)success;
- (void)startGameSuccessEffect;
- (void)onStampPressed;
- (void)gameSucceeded;
- (void)waitRetry;
- (enum GameProcessStatus)process;
- (void)ascendShooter;
- (BOOL)ascendEnemy;
- (BOOL)actionCurrentEnemy;
- (void)decideNextEnemyAction;
- (BOOL)processShotWithMotion: (BOOL)motion;
- (void)shoot;
- (BOOL)shotEnemy: (Enemy*)enemy;
- (void)processItemWithMotion: (BOOL)motion;
- (void)getItem: (enum ItemType)itemType;

@end

@implementation MainGameController

@synthesize window=window_;
@synthesize view=view_;
@synthesize canvasView=canvasView_;
@synthesize scoreView=scoreView_;
@synthesize itemView=itemView_;
@synthesize bannerBaseView=bannerBaseView_;
@synthesize gameoverMenuView=gameoverMenuView_;
@synthesize retryMenuView=retryMenuView_;
@synthesize menuButton=menuButton_;
@synthesize stageLabel=stageLabel_;
@synthesize titleLabel=titleLabel_;

@synthesize shooterLayer=shooterLayer_;
@synthesize shotLayer=shotLayer_;
@synthesize enemyLayer=enemyLayer_;
@synthesize itemLayer=itemLayer_;
@synthesize stampLayer=stampLayer_;

@synthesize shooter=shooter_;

@synthesize shotList=shotList_;

@synthesize enemyList = enemyList_;
@synthesize headEnemy=headEnemy_;
@synthesize currentEnemy=currentEnemy_;
@synthesize enemyStatus=enemyStatus_;

@synthesize itemList=itemList_;
@synthesize itemGenerator=itemGenerator_;
@synthesize itemBar=itemBar_;

@synthesize tickTimer=tickTimer_;
@synthesize resetTimer=resetTimer_;
@synthesize touches=touches_;
@synthesize touchStatus=touchStatus_;
@synthesize shooterCounter=shooterCounter_;
@synthesize shotCounter=shotCounter_;
@synthesize enemyCounter=enemyCounter_;
@synthesize itemCounter=itemCounter_;
@synthesize enemyWeight=enemyWeight_;
@synthesize shooterWeight=shooterWeight_;
@synthesize shotWeight=shotWeight_;
@synthesize itemWeight=itemWeight_;
@synthesize stampImageName=stampImageName_;
@synthesize storyType=storyType_;

@synthesize stage=stage_;
@synthesize delegate=delegate_;

- (void)setStampLayer:(CALayer *)stampLayer{
	if(stampLayer_ != stampLayer){
		[stampLayer_ removeFromSuperlayer];
		[stampLayer_ release];
		stampLayer_ = stampLayer;
		[stampLayer_ retain];
	}
}

- (void)setStoryType:(enum PreferenceStoryType)storyType{
	if(storyType_ != storyType){
		storyType_ = storyType;
		if(self.stage != nil){
			self.stageLabel.text = [self.stage stageNameForType: storyType_];
			self.titleLabel.text = [self.stage titleForType: storyType_];
		}
	}
}

- (id)init{
	if((self = [super init]) != nil){
		self.shotList = [NSMutableArray arrayWithCapacity: 0];
		self.enemyList = [NSMutableArray arrayWithCapacity: 0];
		self.itemList = [NSMutableArray arrayWithCapacity: 0];
		self.touches = 0;
		self.touchStatus = kTouchStatusNone;
	}
	return self;
}

// 初期化処理
- (id)initFromNib{
	if((self = [self init]) != nil){
		[[NSBundle mainBundle] loadNibNamed: @"MainGameController"
									  owner: self
									options: nil
		 ];
		[self initLayers];
		[self initScoreBarWithView: self.scoreView];
		[self initItemBarWithView: self.itemView];
	}
	
	return self;
}

// デストラクタ
- (void)dealloc{
	self.delegate = nil;
	self.stage = nil;
	
	self.tickTimer = nil;
	self.resetTimer = nil;
	
	self.window = nil;
	self.view = nil;
	self.shooterLayer = nil;
	self.shotLayer = nil;
	self.enemyLayer = nil;
	self.itemLayer = nil;
	self.stampLayer = nil;
	
	self.shooter = nil;
	self.shotList = nil;
	
	self.currentEnemy = nil;
	self.headEnemy = nil;
	self.enemyList = nil;
	
	self.itemList = nil;
	self.itemGenerator = nil;
	self.itemBar = nil;
	
	self.canvasView = nil;
	self.scoreView = nil;
	self.itemView = nil;
	self.bannerBaseView = nil;
	self.gameoverMenuView = nil;
	self.retryMenuView = nil;
	self.menuButton = nil;
	self.stageLabel = nil;
	self.titleLabel = nil;
	
	self.stampImageName = nil;
	
	[super dealloc];
}

// レイヤーを作成する。重なり順の制御用。
// 自機を設置するレイヤ
// 自弾を設置するレイヤ
// 敵を設置するレイヤ
- (void)initLayers{
	CGRect rect = CGRectMake(0,
							 0,
							 self.view.frame.size.width,
							 self.view.frame.size.height
							 );
	self.shooterLayer = [CALayer layer];
	self.shooterLayer.frame = rect;
	
	self.shotLayer = [CALayer layer];
	self.shotLayer.frame = rect;
	
	self.enemyLayer = [CALayer layer];
	self.enemyLayer.frame = rect;
	
	self.itemLayer = [CALayer layer];
	self.itemLayer.frame = rect;
	
	[self.canvasView.layer addSublayer: self.enemyLayer];
	[self.canvasView.layer addSublayer: self.shooterLayer];
	[self.canvasView.layer addSublayer: self.itemLayer];
	[self.canvasView.layer addSublayer: self.shotLayer];
}

// スコア表示部の初期化
- (void)initScoreBarWithView:(UIView *)view{
	// TODO
}


// 取得アイテム表示部の初期化
- (void)initItemBarWithView: (UIView*)view{
	self.itemBar = [[[ItemBar alloc] initWithLayer: view.layer] autorelease];
}

// ウィンドウの設定(タッチイベント取得用)
- (void)setWindow:(UIEventWindow *)window{
	if(window_ != nil){
		window_.touchesEventDelegate = nil;
	}
	window_ = window;
	window_.touchesEventDelegate = self;
}

// ステージ開始
- (void)startStage: (Stage*)stage{
	[CATransaction begin];
	[CATransaction setDisableActions: YES];
	
	self.stampLayer = nil;	// クリアスタンプを削除
	self.stage = stage;
	
	self.stageLabel.text = [stage stageNameForType: self.storyType];
	self.titleLabel.text = [stage titleForType: self.storyType];
	
	self.enemyWeight = [[stage.gameParameter.weight valueForKey: @"ikedam"] integerValue];
	if(self.enemyWeight <= 0){
		self.enemyWeight = kEnemyWait;
	}
	self.shooterWeight = [[stage.gameParameter.weight valueForKey: @"minidam"] integerValue];
	if(self.shooterWeight <= 0){
		self.shooterWeight = kShooterWait;
	}
	self.shotWeight = [[stage.gameParameter.weight valueForKey: @"curry"] integerValue];
	if(self.shotWeight <= 0){
		self.shotWeight = kShotWait;
	}
	self.itemWeight = [[stage.gameParameter.weight valueForKey: @"item"] integerValue];
	if(self.itemWeight <= 0){
		self.itemWeight = kItemWait;
	}
	
	// ミニダムの配置
	self.shooter = [[[Shooter alloc] initWithLayer: self.shooterLayer
												 x: (320 - kShooterWidth) / 2
												 y: kShooterTop
					 ] autorelease];
	self.shooterCounter = 0;
	
	// 弾
	[self.shotList removeAllObjects];
	self.shotCounter = 0;
	
	// 敵の配置
	id<EnemyLocator> enemyLocator = [stage.gameParameter getEnemyLocator];
	[self.enemyList removeAllObjects];
	for(Enemy* enemy in [enemyLocator getEnemyListOnLayer: self.enemyLayer]){
		[self addEnemy: enemy];
	}
	self.enemyStatus = kEnemyActionStatusRight;
	self.currentEnemy = self.headEnemy;
	self.enemyCounter = 0;
	
	// アイテムの配置
	self.itemCounter = 0;
	[self.itemList removeAllObjects];
	[self.itemBar reset];
	for(NSString* key in [stage.gameParameter.items keyEnumerator]){
		[self.itemBar setValue: [stage.gameParameter.items valueForKey: key] forKey: key];
	}
	
	self.itemGenerator = [stage.gameParameter getItemGenerator];
	self.itemGenerator.itemBar = self.itemBar;
	
	[CATransaction commit];
}

- (void)resetStage{
	[CATransaction begin];
	[CATransaction setDisableActions: YES];
	// ミニダム削除
	self.shooter = nil;
	
	// 弾削除
	[self.shotList removeAllObjects];
	
	// 敵削除
	[self.enemyList removeAllObjects];
	self.currentEnemy = nil;
	self.headEnemy = nil;
	
	// アイテムの削除
	[self.itemList removeAllObjects];
	self.itemGenerator = nil;
	[CATransaction commit];
}

- (void)setTickTimer:(NSTimer *)timer{
	if(tickTimer_ != nil){
		[tickTimer_ invalidate];
		[tickTimer_ release];
		tickTimer_ = nil;
	}
	tickTimer_ = [timer retain];
}

- (void)setResetTimer:(NSTimer *)timer{
	if(resetTimer_ != nil){
		[resetTimer_ invalidate];
		[resetTimer_ release];
		resetTimer_ = nil;
	}
	resetTimer_ = [timer retain];
}

// 敵のリンクリストへの追加
- (void)addEnemy:(Enemy*)enemy{
	[self.enemyList addObject: enemy];
	if(self.headEnemy == nil){
		self.headEnemy = enemy;
	}else{
		[self.headEnemy insertPriorEnemy: enemy];
	}
}

- (void)gameover: (BOOL)success{
	if(success){
		self.menuButton.enabled = NO;
		self.resetTimer = [NSTimer scheduledTimerWithTimeInterval: 0.5f
														   target: self
														 selector: @selector(startGameSuccessEffect)
														 userInfo: nil
														  repeats: NO
						   ];
	}else{
		self.menuButton.enabled = NO;
		self.resetTimer = [NSTimer scheduledTimerWithTimeInterval: 3.0f
														   target: self
														 selector: @selector(waitRetry)
														 userInfo: nil
														  repeats: NO
						   ];
	}
}

// スタンプがおされたので、揺れるエフェクトと完了処理。
- (void)onStampPressed{
    CGFloat t = 5.0; // 揺れ幅
    CGAffineTransform translateRight = CGAffineTransformTranslate(CGAffineTransformIdentity, t, 0.0);
    CGAffineTransform translateLeft = CGAffineTransformTranslate(CGAffineTransformIdentity, -t, 0.0);
	
	// 左にずれた状態から
	self.canvasView.transform = translateLeft;
	
	// 右にずらすアニメーションを繰り返す。
    [UIView animateWithDuration: 0.05
						  delay: 0.0
						options: UIViewAnimationOptionAutoreverse|UIViewAnimationOptionRepeat
					 animations: ^{
						 [UIView setAnimationRepeatCount:2];
						 self.canvasView.transform = translateRight;
					 }
					 completion: ^(BOOL finished) {
						 self.canvasView.transform = CGAffineTransformIdentity;
						 self.resetTimer = [NSTimer scheduledTimerWithTimeInterval: 2.0f
																			target: self
																		  selector: @selector(gameSucceeded)
																		  userInfo: nil
																		   repeats: NO
											];
					 }
	 ];
	return;
}

- (void)startGameSuccessEffect{
	// スタンプ表示開始
	[CATransaction begin];
	self.stampLayer = [CALayer layerImageNamed: self.stampImageName];
	self.stampLayer.opacity = 0;
	self.stampLayer.position = CGPointMake(
										   self.canvasView.layer.frame.size.width / 2,
										   self.canvasView.layer.frame.size.height / 2
										   );
	self.stampLayer.transform = 
		CATransform3DMakeScale(2.0, 2.0, 2.0);
	[self.canvasView.layer addSublayer: self.stampLayer];
	[CATransaction commit];
	[CATransaction flush];
	
	// スタンプが押される
	[CATransaction begin];
	[CATransaction setAnimationDuration: 1.0];
	[CATransaction setAnimationTimingFunction: [CAMediaTimingFunction functionWithName: kCAMediaTimingFunctionEaseIn]];
	
	[CATransaction setCompletionBlock: ^{
		[self onStampPressed];
	}];
	self.stampLayer.opacity = 1.0;
	self.stampLayer.transform = CATransform3DIdentity;
	[CATransaction commit];
}

- (void)gameSucceeded{
	self.resetTimer = nil;
	self.menuButton.enabled = YES;
	if([self.delegate respondsToSelector: @selector(gameSucceeded)]){
		self.retryMenuView.hidden = YES;
		self.gameoverMenuView.hidden = YES;
		[self resetStage];
		[self.delegate gameSucceeded];
	}
}

- (void)waitRetry{
	self.resetTimer = nil;
	self.menuButton.enabled = YES;
	self.gameoverMenuView.hidden = NO;
}

- (void)reset{
	[self resetStage];
	[self startStage: self.stage];
	[self startTick];
}


- (void)startTick{
	self.tickTimer = [NSTimer scheduledTimerWithTimeInterval: kMainTick
													  target: self
													selector: @selector(tick)
													userInfo: nil
													 repeats: YES
					  ];
}

- (void)stopTick{
	self.tickTimer = nil;
}

- (void)tick{
	[CATransaction begin];
	[CATransaction setDisableActions: YES];
	enum GameProcessStatus status = [self process];
	[CATransaction commit];
	if(status != kGameProcessStatusContinue){
		// ゲーム終了処理
		self.tickTimer = nil;	// タイマー停止
		[self gameover: (status == kGameProcessStatusSuccess)];
	}
}

// ゲームの１クロックの処理。
// ゲーム続行か否かを返す。
- (enum GameProcessStatus)process{
	// 自機の処理
	if(++self.shooterCounter > self.shooterWeight){
		[self ascendShooter];
		self.shooterCounter = 0;
	}
	
	// 敵の処理
	if(++self.enemyCounter > self.enemyWeight){
		if(![self ascendEnemy]){
			// ゲーム終了
			// 敵の侵略 == ゲームオーバー
			return kGameProcessStatusFailure;
		}
		self.enemyCounter = 0;
	}
	
	// 弾の処理
	if(++self.shotCounter > self.shotWeight){
		if(![self processShotWithMotion: YES]){
			// ゲーム終了
			// 敵を倒した == クリア
			return kGameProcessStatusSuccess;
		}
		self.shotCounter = 0;
	}else{
		if(![self processShotWithMotion: NO]){
			// ゲーム終了
			// 敵を倒した == クリア
			return kGameProcessStatusSuccess;
		}
	}
	
	// アイテムの処理
	[self.itemBar tick];
	if(++self.itemCounter > self.itemWeight){
		[self processItemWithMotion: YES];
		self.itemCounter = 0;
	}else{
		[self processItemWithMotion: NO];
	}
	
	return kGameProcessStatusContinue;
}

- (void)ascendShooter{
	switch(self.touchStatus){
		case kTouchStatusFire:
			self.touchStatus = kTouchStatusNone;
			if([self.shooter fire] && [self.itemBar useShot]){
				[self shoot];
			}
			break;
		case kTouchStatusLeft:
			[self.shooter goLeft];
			break;
		case kTouchStatusRight:
			[self.shooter goRight];
			break;
		default:
			[self.shooter tick];
			break;
	}
}

// 敵の処理を進める
// ゲーム継続か否かを返す
- (BOOL)ascendEnemy{
	if(![self actionCurrentEnemy]){
		return NO;
	}
	
	// 処理対象を次の敵へ
	self.currentEnemy = self.currentEnemy.nextEnemy;
	if(self.currentEnemy == self.headEnemy){
		// 処理が一周したよ！
		[self decideNextEnemyAction];
	}
	return YES;
}

// 現在の処理対象の敵を処理する
// ゲーム続行の場合はYES
// ゲーム停止の場合はNO
- (BOOL)actionCurrentEnemy{
	switch(self.enemyStatus){
		case kEnemyActionStatusRight:	// 右に進んでる
		case kEnemyActionStatusRightToDown:	// 右に進んでいるが、次回は下に移動する必要がある。
			if([self.currentEnemy stepRight]){
				// 右はしに到達した
				self.enemyStatus = kEnemyActionStatusRightToDown;
			}
			break;
		case kEnemyActionStatusLeft:	// 左に進んでいる
		case kEnemyActionStatusLeftToDown:	// 左に進んでいるが、次回は下に移動する必要がある。
			if([self.currentEnemy stepLeft]){
				// 右はしに到達した
				self.enemyStatus = kEnemyActionStatusLeftToDown;
			}
			break;
		case kEnemyActionStatusDownToRight:	// 下に進んでおり、次回は右に進む必要がある
		case kEnemyActionStatusDownToLeft:	// 下に進んでおり、次回は左に進む必要がある	
			if([self.currentEnemy stepDown]){
				// 下端に到達した
				// TODO: ゲームオーバーの処理
				return NO;
			}
			break;
	}
	return YES;
}

- (void)decideNextEnemyAction{
	switch(self.enemyStatus){
		case kEnemyActionStatusRightToDown:	// 右に進んでいるが、次回は下に移動する必要がある。
			self.enemyStatus = kEnemyActionStatusDownToLeft;
			break;
		case kEnemyActionStatusLeftToDown:	// 左に進んでいるが、次回は下に移動する必要がある。
			self.enemyStatus = kEnemyActionStatusDownToRight;
			break;
		case kEnemyActionStatusDownToRight:	// 下に進んでおり、次回は右に進む必要がある
			self.enemyStatus = kEnemyActionStatusRight;
			break;
		case kEnemyActionStatusDownToLeft:	// 下に進んでおり、次回は左に進む必要がある	
			self.enemyStatus = kEnemyActionStatusLeft;
			break;
	}
}

// 弾の処理
// ゲーム続行か否かを返す
- (BOOL)processShotWithMotion:(BOOL)motion{
	BOOL ret=YES;
	NSMutableArray* shotListToRemove = [NSMutableArray arrayWithCapacity: 0];
	for(Shot* shot in self.shotList){
		if(shot.status != kShotStatusRunning){
			[shotListToRemove addObject: shot];
			continue;
		}
		if(motion){
			[shot ascend];
		}
		
		CGRect shotRect = [shot hitRect];
		NSMutableArray* hitEnemyList = [NSMutableArray arrayWithCapacity: 0];
		for(Enemy* enemy in self.enemyList){
			CGRect enemyRect = [enemy hitRect];
			if(CGRectIntersectsRect(shotRect, enemyRect)){
				[hitEnemyList addObject: enemy];
			}
		}
		if([hitEnemyList count] > 0){
			[shotListToRemove addObject: shot];
			Enemy* enemy = nil;
			if([hitEnemyList count] == 1){
				enemy = [hitEnemyList objectAtIndex: 0];
			}else{
				// 複数の敵に当たっている場合、よりX位置の中心点が近い敵を採用する。
				int nearest = INT_MAX;
				int shotX = shot.position.x + (kShotWidth / 2);
				for(Enemy* cand in hitEnemyList){
					int enemyX = cand.position.x + (kEnemyWidth / 2);
					if(nearest > abs(shotX - enemyX)){
						nearest = abs(shotX - enemyX);
						enemy = cand;
					}
				}
			}
			if(![self shotEnemy: enemy]){
				// ゲーム終了
				return NO;
			}
		}
	}
	
	for(Shot* shot in shotListToRemove){
		[self.shotList removeObject: shot];
	}
	
	return ret;
}

// 弾を発射する
- (void)shoot{
	CGPoint shooterPos = self.shooter.position;
	int x = shooterPos.x + (kShooterWidth - kShotWidth) / 2;
	int y = shooterPos.y - kShotHeight;
	
	Shot* shot = [[[Shot alloc] initWithLayer: self.shotLayer
											x: x
											y: y
				   ] autorelease];
	shot.slide = [[self.stage.gameParameter.curry valueForKey: @"slide"] integerValue];
	[self.shotList addObject: shot];
}

// 敵が被弾した
// ゲーム継続か否かを返す。
- (BOOL)shotEnemy:(Enemy *)enemy{
	if(--enemy.hits > 0){
		// 敵はまだ死んでいない
		return YES;
	}
	
	if([self.enemyList count] == 1){
		// TODO: すべての敵を倒した！
		return NO;
	}
	
	// 対象の敵が先頭の敵だったら...
	if(enemy == self.headEnemy){
		self.headEnemy = enemy.nextEnemy;
		// 対象の敵が現在処理中の敵だったら...
		// 先頭の敵 == 現在の処理中の敵 == 削除する敵
		// ということなので、さっきターン処理をしたばっかり。
		if(enemy == self.currentEnemy){
			// 処理対象を次の敵へ
			self.currentEnemy = self.currentEnemy.nextEnemy;
		}
	}else{
		// 対象の敵が現在処理中の敵だったら...敵のターン処理を実施。
		if(enemy == self.currentEnemy){
			// 処理対象を次の敵へ
			self.currentEnemy = self.currentEnemy.nextEnemy;
			if(self.currentEnemy == self.headEnemy){
				// 処理が一周したよ！
				[self decideNextEnemyAction];
			}
		}
	}
	
	// 敵の削除処理
	[enemy remove];
	[self.enemyList removeObject: enemy];
	
	return YES;
}

// アイテムの処理をする
- (void)processItemWithMotion:(BOOL)motion{
	CGRect shooterRect = [self.shooter hitRect];
	NSMutableArray* itemListToRemove = [NSMutableArray arrayWithCapacity: 0];
	for(Item* item in self.itemList){
		// もう画面からはみ出ている？
		if(item.status != kShotStatusRunning){
			[itemListToRemove addObject: item];
			continue;
		}
		// アイテムの移動
		if(motion){
			[item ascend];
		}
		
		// あたり判定
		CGRect itemRect = [item hitRect];
		if(CGRectIntersectsRect(shooterRect, itemRect)){
			[itemListToRemove addObject: item];
			[self getItem: item.itemType];
		}
	}
	
	for(Item* item in itemListToRemove){
		[self.itemList removeObject: item];
	}
	if(motion){
		// アイテムの出現判定
		enum ItemType nextItem = [self.itemGenerator getNextItem];
		if(nextItem != kItemTypeNone){
			Item* item = [[[Item alloc] initWithLayer: self.itemLayer itemType: nextItem] autorelease];
			[self.itemList addObject: item];
		}
	}
}

// アイテムの取得処理
- (void)getItem: (enum ItemType)itemType{
	switch(itemType){
		case kItemTypeCake:
			[self.shooter eat];
			break;
		default:
			[self.shooter get];
			[self.itemBar addItem: itemType];
			break;
	}
}

- (IBAction)openMenu: (id)sender{
	[self stopTick];
	self.retryMenuView.hidden = NO;
}

- (IBAction)closeMenu: (id)sender{
	self.retryMenuView.hidden = YES;
	[self startTick];
}

- (IBAction)retry: (id)sender{
	self.retryMenuView.hidden = YES;
	self.gameoverMenuView.hidden = YES;
	[self reset];
}

- (IBAction)abortGame: (id)sender{
	if([self.delegate respondsToSelector: @selector(gameAbort)]){
		self.retryMenuView.hidden = YES;
		self.gameoverMenuView.hidden = YES;
		[self resetStage];
		[self.delegate gameAbort];
	}
}

- (IBAction)giveupGame: (id)sender{
	if([self.delegate respondsToSelector: @selector(gameFailed)]){
		self.retryMenuView.hidden = YES;
		self.gameoverMenuView.hidden = YES;
		[self resetStage];
		[self.delegate gameFailed];
	}
}



- (void)window:(UIWindow*)window touchesBegan:(NSSet *)touches withEvent:(UIEvent *)event{
	// タッチ箇所を更新
	self.touches += [touches count];
	
	if(self.touches > 1){
		// ２カ所同時にタッチされたらなにもしない
		return;
	}
	
	// タッチ位置から処理を決定
	for(UITouch* touch in touches){
		CGPoint pt = [touch locationInView: self.canvasView];
		
		// 発射？
		if(CGRectContainsPoint([self.shooter fireTouchRect], pt)){
			self.touchStatus = kTouchStatusFire;
		}else if(CGRectContainsPoint([self.shooter leftTouchRect], pt)){
			self.touchStatus = kTouchStatusLeft;
		}else if(CGRectContainsPoint([self.shooter rightTouchRect], pt)){
			self.touchStatus = kTouchStatusRight;
		}
	}
}

- (void)window:(UIWindow*)window touchesCancelled:(NSSet *)touches withEvent:(UIEvent *)event{
	self.touches -= [touches count];
	if(self.touches <= 0){
		self.touchStatus = kTouchStatusNone;
		self.touches = 0;
	}
}

- (void)window:(UIWindow*)window touchesEnded:(NSSet *)touches withEvent:(UIEvent *)event{
	self.touches -= [touches count];
	if(self.touches <= 0){
		self.touchStatus = kTouchStatusNone;
		self.touches = 0;
	}
}

- (void)window:(UIWindow*)window touchesMoved:(NSSet *)touches withEvent:(UIEvent *)event{
}

@end
