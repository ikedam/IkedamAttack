//
//  StageSelectController.m
//  Attack
//
//  Created by minidam on 11/05/08.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import "StageSelectController.h"

@interface StageSelectController ();

@property(retain) UIView* view;
@property(retain) UIView* bannerBaseView;
@property(retain) UIScrollView* scrollView;
@property(retain) UIButton* priorButton;
@property(retain) UIButton* nextButton;
@property(retain) UIButton* startButton;
@property(retain) NSMutableArray* stageList;
@property(assign) NSInteger currentStage;
@property(retain) NSMutableArray* stageInfoList;
@property(assign) enum StageSelectContentState contentState;
@property(assign) BOOL scrolling;
@property(retain) NSTimer* repeatTimer;

-(void)buildScrollView;
-(void)updateContents;
-(StageInfo*)stageInfo: (NSInteger)idx;

@end

@implementation StageSelectController

@synthesize view=view_;
@synthesize bannerBaseView=bannerBaseView_;
@synthesize scrollView=scrollView_;
@synthesize priorButton=priorButton_;
@synthesize nextButton=nextButton_;
@synthesize startButton=startButton_;
@synthesize stageList=stageList_;
@synthesize currentStage=currentStage_;
@synthesize stageInfoList=stageInfoList_;
@synthesize delegate=delegate_;
@synthesize contentState=contentState_;
@synthesize scrolling=scrolling_;
@synthesize repeatTimer=repeatTimer_;
@synthesize stampImageName=stampImageName_;
@synthesize storyType=storyType_;

-(void)setRepeatTimer:(NSTimer *)timer{
	if(repeatTimer_ != timer){
		[repeatTimer_ invalidate];
		[repeatTimer_ release];
		repeatTimer_ = [timer retain];
	}
}

- (void)setStampImageName:(NSString *)stampImageName{
	if(stampImageName_ != stampImageName && ![stampImageName_ isEqual: stampImageName]){
		[stampImageName_ release];
		stampImageName_ = [stampImageName copyWithZone: NULL];
		for(StageInfo* stageInfo in self.stageInfoList){
			stageInfo.stampImageName = stampImageName_;
		}
	}
}

- (void)setStoryType:(enum PreferenceStoryType)storyType{
	if(storyType_ != storyType){
		storyType_ = storyType;
		for(StageInfo* stageInfo in self.stageInfoList){
			stageInfo.storyType = storyType_;
		}
	}
}

+ (void)initialize{
	NSUserDefaults* defaults = [NSUserDefaults standardUserDefaults];
	[defaults registerDefaults: [NSDictionary dictionaryWithObjectsAndKeys:
								 [NSNumber numberWithInteger: 0],
								 kDefaultStageKey,
								 nil
								 ]
	 ];
}

-(id)initFromNib{
	if((self = [self init]) != nil){
		[[NSBundle mainBundle] loadNibNamed: @"StageSelectController"
									  owner: self
									options: nil
		 ];
		self.stageList = [NSMutableArray arrayWithCapacity: 0];
		self.stageInfoList = [NSMutableArray arrayWithCapacity: 3];
		[self buildScrollView];
	}
	return self;
}


-(void)dealloc{
	self.repeatTimer = nil;
	self.delegate = nil;
	self.bannerBaseView = nil;
	self.view = nil;
	self.scrollView.delegate = nil;
	self.scrollView = nil;
	self.nextButton = nil;
	self.priorButton = nil;
	self.startButton = nil;
	self.stageList = nil;
	self.stageInfoList = nil;
	self.stampImageName = nil;
	
	[super dealloc];
}

// スクロールビューの初期化
-(void)buildScrollView{
	[self.stageInfoList removeAllObjects];
	int width = self.scrollView.frame.size.width;
	int height = self.scrollView.frame.size.height;
	for(int i = 0; i < 3; ++i){
		StageInfo* stageInfo = [[[StageInfo alloc] initFromNib] autorelease];
		stageInfo.view.frame = CGRectMake(width * i,
									 0,
									 width,
									 height
									 );
		[self.scrollView addSubview: stageInfo.view];
		stageInfo.stampImageName = self.stampImageName;
		stageInfo.storyType = self.storyType;
		[self.stageInfoList addObject: stageInfo];
	}
	self.scrollView.delegate = self;
	self.contentState = kStageSelectContentStateNone;
}

// スクロールビューの中身の取得
-(StageInfo*)stageInfo: (NSInteger)idx{
	return [self.stageInfoList objectAtIndex: idx];
}

// ステージデータを読み込む
- (BOOL)loadStages{
	NSUserDefaults* defaults = [NSUserDefaults standardUserDefaults];
	
	[self.stageList removeAllObjects];
	BOOL lastCompleted = YES; // 一つ前のステージをクリアしているか？
	
	// ステージデータはstageXX.xmlというファイル名である前提。また、連番であること前提。
	for(int i = 1;; ++i){
		NSURL* url = [[NSBundle mainBundle] URLForResource: [NSString stringWithFormat: @"stage%02d", i]
											 withExtension: @"xml"];
		if(url == nil){
			// ファイルがないので終了。
			break;
		}
		
		Stage* stage = [[[Stage alloc] initFromXml: url] autorelease];
		if(stage == nil){
			return NO;
		}
		stage.stageNum = i;
		stage.open = lastCompleted;
		
		// クリア済みフラグの取得
		//[defaults setBool: YES forKey: [NSString stringWithFormat: kDefaultStageCompleteKeyFormat, stage.stageNum]];
		stage.completed = [defaults boolForKey: [NSString stringWithFormat: kDefaultStageCompleteKeyFormat, stage.stageNum]];
		[self.stageList addObject: stage];
		
		lastCompleted = stage.completed;
	}
	return YES;
}

-(void)setContentState:(enum StageSelectContentState)state{
	switch(state){
		case kStageSelectContentStateNone:
		case kStageSelectContentStateFirstAndLast:
			self.priorButton.enabled = NO;
			self.nextButton.enabled = NO;
			break;
		case kStageSelectContentStateFirst:
			self.priorButton.enabled = NO;
			self.nextButton.enabled = YES;
			break;
		case kStageSelectContentStateMid:
			self.priorButton.enabled = YES;
			self.nextButton.enabled = YES;
			break;
		case kStageSelectContentStateLast:
			self.priorButton.enabled = YES;
			self.nextButton.enabled = NO;
			break;
	}
	contentState_=state;
}

// 指定されたストーリーを表示する
-(void)showStory: (NSInteger)story{
	self.currentStage = story - 1;
}

-(void)setCurrentStage:(NSInteger)story{
	if(story >= [self.stageList count]){
		story = [self.stageList count] - 1;
	}
	if(story < 0){
		story = 0;
	}
	currentStage_ = story;
	[self updateContents];
}

// 表示内容の更新
-(void)updateContents{
	NSInteger stages = [self.stageList count];
	int width = self.scrollView.frame.size.width;
	int height = self.scrollView.frame.size.height;
	
	if(self.currentStage >= stages){
		// 無効
		self.contentState = kStageSelectContentStateNone;
	}else if(stages == 1){
		// ステージが１つしかない
		self.contentState = kStageSelectContentStateFirstAndLast;
	}else if(self.currentStage == 0){
		// 先頭
		self.contentState = kStageSelectContentStateFirst;
	}else if(self.currentStage == stages - 1){
		// 末尾
		self.contentState = kStageSelectContentStateLast;
	}else{
		self.contentState = kStageSelectContentStateMid;
	}
	
	switch(self.contentState){
		case kStageSelectContentStateNone:
			[self stageInfo: 0].stage = nil;
			[self stageInfo: 1].stage = nil;
			[self stageInfo: 2].stage = nil;
			self.scrollView.contentSize = CGSizeMake(width, height);
			self.scrollView.contentOffset = CGPointMake(0, 0);
			break;
		case kStageSelectContentStateFirstAndLast:
			[self stageInfo: 0].stage = [self.stageList objectAtIndex: self.currentStage];
			[self stageInfo: 1].stage = nil;
			[self stageInfo: 2].stage = nil;
			self.scrollView.contentSize = CGSizeMake(width, height);
			self.scrollView.contentOffset = CGPointMake(0, 0);
			break;
		case kStageSelectContentStateFirst:
			[self stageInfo: 0].stage = [self.stageList objectAtIndex: self.currentStage];
			[self stageInfo: 1].stage = [self.stageList objectAtIndex: self.currentStage + 1];
			[self stageInfo: 2].stage = nil;
			self.scrollView.contentSize = CGSizeMake(width * 2, height);
			self.scrollView.contentOffset = CGPointMake(0, 0);
			break;
		case kStageSelectContentStateLast:
			[self stageInfo: 0].stage = [self.stageList objectAtIndex: self.currentStage - 1];
			[self stageInfo: 1].stage = [self.stageList objectAtIndex: self.currentStage];
			[self stageInfo: 2].stage = nil;
			self.scrollView.contentSize = CGSizeMake(width * 2, height);
			self.scrollView.contentOffset = CGPointMake(width, 0);
			break;
		default: //kStageSelectContentStateMid
			[self stageInfo: 0].stage = [self.stageList objectAtIndex: self.currentStage - 1];
			[self stageInfo: 1].stage = [self.stageList objectAtIndex: self.currentStage];
			[self stageInfo: 2].stage = [self.stageList objectAtIndex: self.currentStage + 1];
			self.scrollView.contentSize = CGSizeMake(width * 3, height);
			self.scrollView.contentOffset = CGPointMake(width, 0);
			break;
	}
	if(self.contentState != kStageSelectContentStateNone){
		Stage* stage = [self.stageList objectAtIndex: self.currentStage];
		self.startButton.enabled = stage.open;
	}else{
		self.startButton.enabled = NO;
	}
}

// スクロールされた(ユーザの操作によるもの)
-(void)scrollViewDidEndDecelerating:(UIScrollView *)_scrollView{
	int width = self.scrollView.frame.size.width;
	CGFloat x = self.scrollView.contentOffset.x;
	self.scrolling = NO;
	
	switch(self.contentState){
		case kStageSelectContentStateNone:
			// 何もないんだから選択のしようがない
			return;
		case kStageSelectContentStateFirstAndLast:
			// １つしかないから変更のしようがない
			return;
		case kStageSelectContentStateFirst:
			// 次にしかいきようがない
			if(x < width){
				return;
			}
			self.currentStage += 1;
			break;
		case kStageSelectContentStateLast:
			// 前にしかいきようがない
			if(width <= x){
				return;
			}
			self.currentStage -= 1;
			break;
		default: //kStageSelectContentStateMid
			if(x < width){
				self.currentStage -= 1;
			}else if(x < width * 2){
				return;
			}else{
				self.currentStage += 1;
			}
			break;
	}
}

// スクロールされた
- (void)scrollViewDidEndScrollingAnimation:(UIScrollView *)scrollView{
	int width = self.scrollView.frame.size.width;
	int x = self.scrollView.contentOffset.x;
	self.scrolling = NO;
	
	if(x % width == 0){
		[self scrollViewDidEndDecelerating: self.scrollView];
	}
}

-(IBAction)goPriorUp: (id)sender{
	self.repeatTimer = nil;
}

-(IBAction)goPriorDown: (id)sender{
	[self goPrior];
	self.repeatTimer = [NSTimer scheduledTimerWithTimeInterval: 0.5f
														target: self
													  selector: @selector(goPrior)
													  userInfo: nil
													   repeats: YES
						];
}

// 前へ
-(void)goPrior{
	if(self.scrolling){
		return;
	}
	//int width = self.scrollView.frame.size.width;
	
	switch(self.contentState){
		case kStageSelectContentStateNone:
		case kStageSelectContentStateFirstAndLast:
		case kStageSelectContentStateFirst:
			break;
		case kStageSelectContentStateLast:
			[self.scrollView setContentOffset: CGPointMake(0, 0)
									 animated: YES
			 ];
			self.scrolling = YES;
			break;
		default: //kStageSelectContentStateMid
			[self.scrollView setContentOffset: CGPointMake(0, 0)
									 animated: YES
			 ];
			self.scrolling = YES;
			break;
	}
}


-(IBAction)goNextUp: (id)sender{
	self.repeatTimer = nil;
}

-(IBAction)goNextDown: (id)sender{
	[self goNext];
	self.repeatTimer = [NSTimer scheduledTimerWithTimeInterval: 0.5f
														target: self
													  selector: @selector(goNext)
													  userInfo: nil
													   repeats: YES
						];
}


// 次へ
-(void)goNext{
	if(self.scrolling){
		return;
	}
	int width = self.scrollView.frame.size.width;
	switch(self.contentState){
		case kStageSelectContentStateNone:
		case kStageSelectContentStateFirstAndLast:
		case kStageSelectContentStateLast:
			break;
		case kStageSelectContentStateFirst:
			[self.scrollView setContentOffset: CGPointMake(width, 0)
									 animated: YES
			 ];
			self.scrolling = YES;
			break;
		default: //kStageSelectContentStateMid
			[self.scrollView setContentOffset: CGPointMake(width * 2, 0)
									 animated: YES
			 ];
			self.scrolling = YES;
			break;
	}
}

// 「開始」ボタンが押された
-(IBAction)startStage: (id)sender{
	[self saveSelect];
	Stage* stage = [self.stageList objectAtIndex: self.currentStage];
	if(stage.open){
		[self.delegate stageSelected: stage];
	}
}

// 「戻る」ボタンが押された
-(IBAction)cancel: (id)sender{
	[self saveSelect];
	[self.delegate stageCanceled];
}

-(void)loadSelect{
	NSUserDefaults* defaults = [NSUserDefaults standardUserDefaults];
	NSInteger stage = [defaults integerForKey: kDefaultStageKey];
	if(stage < 0){
		stage = 0;
	}
	if([self.stageList count] <= stage){
		stage = [self.stageList count] - 1;
	}
	
	self.currentStage = stage;
}

-(void)saveSelect{
	NSUserDefaults* defaults = [NSUserDefaults standardUserDefaults];
	[defaults setInteger: self.currentStage forKey: kDefaultStageKey];
}

-(void)completeStage{
	Stage* stage = [self.stageList objectAtIndex: self.currentStage];
	if(stage.completed){
		return;
	}
	NSUserDefaults* defaults = [NSUserDefaults standardUserDefaults];
	[defaults setBool: YES forKey: [NSString stringWithFormat: kDefaultStageCompleteKeyFormat, stage.stageNum]];
	stage.completed = YES;
	
	if(self.currentStage + 1 < [self.stageList count]){
		// 次のステージがオープンになる
		Stage* nextStage = [self.stageList objectAtIndex: self.currentStage + 1];
		nextStage.open = YES;
	}
	
	[self updateContents];
}

@end
