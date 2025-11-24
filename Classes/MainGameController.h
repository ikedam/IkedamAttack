//
//  MainGameController.h
//  Attack
//
//  Created by minidam on 11/04/17.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <QuartzCore/QuartzCore.h>
#import <UIKit/UIKit.h>
#import "Constatns.h"
#import "Shooter.h"
#import "Enemy.h"
#import "UIEventWindow.h"
#import "UIWindowTouchesEventDelegate.h"
#import "Shot.h"
#import "Item.h"
#import "ItemBar.h"
#import "GameEventDelegate.h"
#import "Stage.h"
#import "ItemGenerator.h"
#import "Preference.h"

enum EnemyActionStatus {
	kEnemyActionStatusNone,
	kEnemyActionStatusRight,	// 右に進んでる
	kEnemyActionStatusRightToDown,	// 右に進んでいるが、次回は下に移動する必要がある。
	kEnemyActionStatusLeft,	// 左に進んでいる
	kEnemyActionStatusLeftToDown,	// 左に進んでいるが、次回は下に移動する必要がある。
	kEnemyActionStatusDownToRight,	// 下に進んでおり、次回は右に進む必要がある
	kEnemyActionStatusDownToLeft,	// 下に進んでおり、次回は左に進む必要がある	
};

enum TouchStatus{
	kTouchStatusNone,	// タッチしていない
	kTouchStatusFire,	// 発射
	kTouchStatusLeft,	// 左に進む
	kTouchStatusRight,	// 右に進む
};

// ゲームの進行状況
enum GameProcessStatus{
	kGameProcessStatusContinue,	// 継続
	kGameProcessStatusFailure,	// 負けた
	kGameProcessStatusSuccess,	//　勝った
};


@interface MainGameController : NSObject <UIWindowTouchesEventDelegate>{
@private
	UIEventWindow* window_;
	IBOutlet UIView* view_;
	IBOutlet UIView* canvasView_;
	IBOutlet UIView* scoreView_;
	IBOutlet UIView* itemView_;
	IBOutlet UIView* bannerBaseView_;
	IBOutlet UIView* gameoverMenuView_;
	IBOutlet UIView* retryMenuView_;
	IBOutlet UIButton* menuButton_;
	IBOutlet UILabel* stageLabel_;
	IBOutlet UILabel* titleLabel_;
	
	CALayer* shooterLayer_;
	CALayer* shotLayer_;
	CALayer* enemyLayer_;
	CALayer* itemLayer_;
	CALayer* stampLayer_;
	
	Shooter* shooter_;
	
	NSMutableArray* shotList_;
	
	NSMutableArray* enemyList_;
	Enemy* headEnemy_;
	Enemy* currentEnemy_;
	enum EnemyActionStatus enemyStatus_;
	
	NSMutableArray* itemList_;
	ItemBar* itemBar_;
	id<ItemGenerator> itemGenerator_;
	
	NSTimer* tickTimer_;
	NSTimer* resetTimer_;
	int touches_;
	enum TouchStatus touchStatus_;
	int shooterCounter_;
	int shotCounter_;
	int enemyCounter_;
	int itemCounter_;
	NSInteger enemyWeight_;
	NSInteger shooterWeight_;
	NSInteger itemWeight_;
	NSInteger shotWeight_;
	NSString* stampImageName_;
	enum PreferenceStoryType storyType_;
	
	Stage* stage_;
	id<GameEventDelegate> delegate_;
}

@property(readonly,retain) UIView* view;
@property(readonly,retain) UIView* bannerBaseView;
@property(assign) id<GameEventDelegate> delegate;
@property(assign) UIEventWindow* window;
@property(copy) NSString* stampImageName;
@property(assign) enum PreferenceStoryType storyType;

- (id)initFromNib;
- (void)startStage: (Stage*)stage;
- (void)startTick;
- (void)stopTick;
- (void)reset;
- (IBAction)openMenu: (id)sender;
- (IBAction)closeMenu: (id)sender;
- (IBAction)retry: (id)sender;
- (IBAction)abortGame: (id)sender;
- (IBAction)giveupGame: (id)sender;

@end
