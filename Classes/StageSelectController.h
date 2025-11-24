//
//  StageSelectController.h
//  Attack
//
//  Created by minidam on 11/05/08.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import "StageSelectDelegate.h"
#import "Stage.h"
#import "StageInfo.h"
#import "Preference.h"

// 最後に選んでいたステージ(0から始まるインデックス)
#define kDefaultStageKey	@"stage"
#define kDefaultStageCompleteKeyFormat	@"stageComplete%02d"

enum StageSelectContentState{
	kStageSelectContentStateNone,	// 内容なし
	kStageSelectContentStateFirstAndLast,	// １つだけ
	kStageSelectContentStateFirst, //先頭
	kStageSelectContentStateMid,	// 真ん中
	kStageSelectContentStateLast,	// 末尾
};

@interface StageSelectController : NSObject <UIScrollViewDelegate>{
@private
	IBOutlet UIView* view_;
	IBOutlet UIView* bannerBaseView_;
	IBOutlet UIScrollView* scrollView_;
	IBOutlet UIButton* priorButton_;
	IBOutlet UIButton* nextButton_;
	IBOutlet UIButton* startButton_;
	
	NSMutableArray* stageList_;
	NSInteger currentStage_;
	NSMutableArray* stageInfoList_;
	
	id<StageSelectDelegate> delegate_;
	
	enum StageSelectContentState contentState_;
	BOOL scrolling_;
	
	NSTimer* repeatTimer_;
	
	NSString* stampImageName_;
	enum PreferenceStoryType storyType_;
}

@property(readonly,retain) UIView* view;
@property(readonly,retain) UIView* bannerBaseView;
@property(assign) id<StageSelectDelegate> delegate;
@property(copy) NSString* stampImageName;
@property(assign) enum PreferenceStoryType storyType;

-(id)initFromNib;
-(BOOL)loadStages;
-(void)showStory: (NSInteger)story;
-(IBAction)startStage: (id)sender;
-(IBAction)cancel: (id)sender;
-(IBAction)goPriorDown: (id)sender;
-(IBAction)goPriorUp: (id)sender;
-(void)goPrior;
-(IBAction)goNextDown: (id)sender;
-(IBAction)goNextUp: (id)sender;
-(void)goNext;
-(void)loadSelect;
-(void)saveSelect;
-(void)completeStage;

@end
