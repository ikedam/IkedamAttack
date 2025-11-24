//
//  AttackViewController.m
//  Attack
//
//  Created by minidam on 11/04/17.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import<QuartzCore/QuartzCore.h>

#import "AttackViewController.h"
#import "AttackAppDelegate.h"

@interface AttackViewController ();

@property(retain) UIView* titleView;

@property(retain) StageSelectController* stageSelectController;
@property(retain) MainGameController* mainGameController;
@property(retain) PreferenceController* preferenceController;
@property(retain) HowtoController* howtoController;
@property(retain) GADBannerView* bannerView;
@property(assign) enum AppState state;
@property(retain) Preference* preference;

@property(readonly) NSString* adUnitId;

- (void)setupBannerView;
- (void)setupStageSelect;
- (void)setupMainGame;
- (void)adStart;
- (void)adStop;

@end


@implementation AttackViewController

@synthesize titleView=titleView_;

@synthesize stageSelectController=stageSelectController_;
@synthesize mainGameController=mainGameController_;
@synthesize preferenceController=PreferenceController_;
@synthesize bannerView=bannerView_;
@synthesize state=state_;
@synthesize preference=preference_;
@synthesize howtoController=howtoController_;

/*
// The designated initializer. Override to perform setup that is required before the view is loaded.
- (id)initWithNibName:(NSString *)nibNameOrNil bundle:(NSBundle *)nibBundleOrNil {
    self = [super initWithNibName:nibNameOrNil bundle:nibBundleOrNil];
    if (self) {
        // Custom initialization
    }
    return self;
}
*/

/*
// Implement loadView to create a view hierarchy programmatically, without using a nib.
- (void)loadView {
}
*/


// Implement viewDidLoad to do additional setup after loading the view, typically from a nib.
- (void)viewDidLoad {
    [super viewDidLoad];
	[self setupBannerView];
	[self setupStageSelect];
	[self setupMainGame];
	self.state = kAppStateTitle;
	self.preference = [[[Preference alloc] init] autorelease];
}


/*
// Override to allow orientations other than the default portrait orientation.
- (BOOL)shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)interfaceOrientation {
    // Return YES for supported orientations
    return (interfaceOrientation == UIInterfaceOrientationPortrait);
}
*/

- (void)didReceiveMemoryWarning {
	// Releases the view if it doesn't have a superview.
    [super didReceiveMemoryWarning];
	
	// Release any cached data, images, etc that aren't in use.
}

- (void)viewDidUnload {
	// Release any retained subviews of the main view.
	// e.g. self.myOutlet = nil;
}


- (void)dealloc {
	self.bannerView = nil;
	
	self.titleView = nil;
	
	self.stageSelectController = nil;
	
	self.mainGameController = nil;
	
	self.howtoController = nil;
	
	self.preference = nil;
	
    [super dealloc];
}

// 広告ビュー作成
// ただし、表示はしない。
- (void)setupBannerView{
	self.bannerView = [[[GADBannerView alloc]
						initWithFrame: CGRectMake(0,
												  0,
												  GAD_SIZE_320x50.width,
												  GAD_SIZE_320x50.height
												  )
						] autorelease];
	self.bannerView.adUnitID = self.adUnitId;
	self.bannerView.rootViewController = self;
}

// ゲーム選択画面作成
- (void)setupStageSelect{
	self.stageSelectController = [[[StageSelectController alloc] initFromNib] autorelease];
	self.stageSelectController.delegate = self;
	[self.stageSelectController loadStages];
	[self.stageSelectController loadSelect];
}

// ゲームメイン画面作成
- (void)setupMainGame{
	UIApplication* app = [UIApplication sharedApplication];
	AttackAppDelegate* appDelegate = (AttackAppDelegate*)app.delegate;
	UIEventWindow* window = (UIEventWindow*)appDelegate.window;
	
	self.mainGameController = [[[MainGameController alloc] initFromNib] autorelease];
	self.mainGameController.window = window;
	self.mainGameController.delegate = self;
}

// 状態遷移
- (void)setState:(enum AppState)state{
	enum AppState oldState = self.state;
	if(state == oldState){
		return;
	}
	
	// 古い状態を解除
	switch(oldState){
		case kAppStateTitle:
			if(state != kAppStatePreference && state != kAppStateHowto){
				[self.titleView removeFromSuperview];
			}
			break;
		case kAppStatePreference:
			if(state != kAppStateTitle){
				[self.titleView removeFromSuperview];
			}
			[UIView animateWithDuration: 0.5
							 animations: ^{
								 self.preferenceController.view.transform =
								 CGAffineTransformMakeTranslation(0, self.view.frame.size.height);
							 }
							 completion: ^(BOOL finished){
								 [self.preferenceController.view removeFromSuperview];
								 self.preferenceController = nil;
							 }
			 ];
			/*
			[self.preferenceController.view removeFromSuperview];
			self.preferenceController = nil;
			 */
			break;
		case kAppStateHowto:
			if(state != kAppStateTitle){
				[self.titleView removeFromSuperview];
			}
			[self adStop];
			[self.bannerView removeFromSuperview];
			[UIView animateWithDuration: 0.5
							 animations: ^{
								 self.howtoController.view.transform =
								 CGAffineTransformMakeTranslation(0, self.view.frame.size.height);
							 }
							 completion: ^(BOOL finished){
								 [self.howtoController.view removeFromSuperview];
								 self.howtoController = nil;
							 }
			 ];
			/*
			 [self.howtoController.view removeFromSuperview];
			 self.howtoController = nil;
			 */
			break;
		case kAppStateStageSelect:
			[self.stageSelectController.view removeFromSuperview];
			[self adStop];
			[self.bannerView removeFromSuperview];
			break;
		case kAppStateGame:
			[self.mainGameController.view removeFromSuperview];
			[self adStop];
			[self.bannerView removeFromSuperview];
			break;
	}
	
	// 新しい状態をセットアップ
	switch(state){
		case kAppStateTitle:
			if(oldState != kAppStatePreference && oldState != kAppStateHowto){
				// 上記の状態の場合、もともと表示されているため。
				[self.view addSubview: self.titleView];
			}
			break;
		case kAppStatePreference:
			self.preferenceController = [[[PreferenceController alloc] initFromNib] autorelease];
			self.preferenceController.delegate = self;
			self.preferenceController.preference = self.preference;
			self.preferenceController.view.transform =
			CGAffineTransformMakeTranslation(0, self.view.frame.size.height);
			[self.view addSubview: self.preferenceController.view];
			[UIView animateWithDuration: 0.5
							 animations: ^{
								 self.preferenceController.view.transform =
								 CGAffineTransformIdentity;
							 }
			 ];
			break;
		case kAppStateHowto:
			self.howtoController = [[[HowtoController alloc] initFromNibForStoryType: self.preference.storyType] autorelease];
			self.howtoController.delegate = self;
			self.howtoController.view.transform =
			CGAffineTransformMakeTranslation(0, self.view.frame.size.height);
			[self.view addSubview: self.howtoController.view];
			[UIView animateWithDuration: 0.5
							 animations: ^{
								 self.howtoController.view.transform =
								 CGAffineTransformIdentity;
							 }
							 completion: ^(BOOL finished){
								 [self.howtoController.bannerBaseView addSubview: self.bannerView];
								 [self adStart];
							 }
			 ];
			break;
		case kAppStateStageSelect:
			self.stageSelectController.stampImageName = self.preference.stampImageName;
			self.stageSelectController.storyType = self.preference.storyType;
			[self.view addSubview: self.stageSelectController.view];
			[self.stageSelectController.bannerBaseView addSubview: self.bannerView];
			[self adStart];
			break;
		case kAppStateGame:
			self.mainGameController.stampImageName = self.preference.stampImageName;
			self.mainGameController.storyType = self.preference.storyType;
			[self.view addSubview: self.mainGameController.view];
			[self.mainGameController.bannerBaseView addSubview: self.bannerView];
			[self adStart];
			[self.mainGameController startTick];
			break;
	}
	
	state_ = state;
}

// タイトルの「開始」ボタン押下
// ステージ選択開始
- (IBAction)start: (id)sender {
	if(self.state != kAppStateTitle){
		return;
	}
	self.state = kAppStateStageSelect;
}

// タイトルの「説明」ボタン押下
// 説明ビュー表示
- (IBAction)howto: (id)sender{
	if(self.state != kAppStateTitle){
		return;
	}
	/*
	UIAlertView* alertView = [[[UIAlertView alloc] initWithTitle: @"イケダム襲来"
														message: @"開発中"
													   delegate: nil
											  cancelButtonTitle: @"OK"
											  otherButtonTitles: nil
							   ] autorelease];
	[alertView show];
	 */
	self.state = kAppStateHowto;
}

// 説明終了
- (void)didHowtoFinished{
	if(self.state != kAppStateHowto){
		return;
	}
	self.state = kAppStateTitle;
}


- (IBAction)config: (id)sender{
	if(self.state != kAppStateTitle){
		return;
	}
	self.state = kAppStatePreference;
}

// 設定完了
- (void)didPreferenceFinished{
	if(self.state != kAppStatePreference){
		return;
	}
	self.state = kAppStateTitle;
}

// ステージ選択決定
- (void)stageSelected:(Stage *)stage{
	if(self.state != kAppStateStageSelect){
		return;
	}
	[self.stageSelectController saveSelect];
	[self.mainGameController startStage: stage];
	self.state = kAppStateGame;
}

// ステージ選択キャンセル
- (void)stageCanceled{
	if(self.state != kAppStateStageSelect){
		return;
	}
	[self.stageSelectController saveSelect];
	self.state = kAppStateTitle;
}

// ゲーム終了(クリアした)。
- (void)gameSucceeded{
	if(self.state != kAppStateGame){
		return;
	}
	[self.stageSelectController completeStage];
	self.state = kAppStateStageSelect;
	[self.stageSelectController goNext];
}

// ゲーム終了(ゲームオーバー)。
- (void)gameFailed{
	if(self.state != kAppStateGame){
		return;
	}
	self.state = kAppStateStageSelect;
}


// ゲーム終了(中止)。
- (void)gameAbort{
	if(self.state != kAppStateGame){
		return;
	}
	self.state = kAppStateStageSelect;
}


- (NSString*)adUnitId{
	return @"FIXME";
}

// 広告を表示開始
- (void)adStart{
	GADRequest* request = [GADRequest request];
	request.testing = YES;
	[self.bannerView loadRequest: request];
}

// 広告の表示停止
- (void)adStop{
	[self.bannerView loadRequest: nil];
}

@end
