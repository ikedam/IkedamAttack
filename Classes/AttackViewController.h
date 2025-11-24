//
//  AttackViewController.h
//  Attack
//
//  Created by minidam on 11/04/17.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "StageSelectController.h"
#import "MainGameController.h"
#import "GADBannerView.h"
#import "GameEventDelegate.h"
#import "StageSelectDelegate.h"
#import "Stage.h"
#import "Preference.h"
#import "PreferenceController.h"
#import "PreferenceDelegate.h"
#import "HowtoController.h"
#import "HowtoControllerDelegate.h"

enum AppState{
	kAppStateInit,
	kAppStateTitle,
	kAppStateHowto,
	kAppStatePreference,
	kAppStateStageSelect,
	kAppStateGame,
};

@interface AttackViewController : UIViewController <GameEventDelegate, StageSelectDelegate, PreferenceDelegate, HowtoControllerDelegate> {
@private
	IBOutlet UIView* titleView_;
	
	GADBannerView* bannerView_;
	
	MainGameController* mainGameController_;
	StageSelectController* stageSelectController_;
	PreferenceController* preferenceController_;
	HowtoController* howtoController_;
	
	Preference* preference_;
	
	enum AppState state_;
}

- (IBAction)start: (id)sender;
- (IBAction)howto: (id)sender;
- (IBAction)config: (id)sender;

@end

