//
//  PreferenceController.h
//  Attack
//
//  Created by minidam on 11/05/28.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "Preference.h"
#import "TableViewCellGroup.h"
#import "TableViewCell.h"
#import "PreferenceDelegate.h"

@interface PreferenceController : NSObject<UITableViewDataSource, UITableViewDelegate> {
@private
	IBOutlet UITableViewCell* storyTypeCell_;
	IBOutlet UISegmentedControl* storyTypeControl_;
	
	IBOutlet UITableViewCell* stampTypeCell_;
	IBOutlet UISegmentedControl* stampTypeControl_;
	IBOutlet UIImageView* stampImageView_;
	
	IBOutlet UITableViewCell* gameResetCell_;
	
	IBOutlet UITableViewCell* gotoSiteCell_;
	IBOutlet UITableViewCell* gotoTravelCell_;
	
	IBOutlet UIView* view_;
	
	NSArray* cellGroupList_;
	
	Preference* preference_;
	
	id<PreferenceDelegate> delegate_;
}

@property(retain,readonly) UIView* view;
@property(retain) Preference* preference;
@property(assign) id<PreferenceDelegate> delegate;

-(id)initFromNib;
-(IBAction)donePressed: (id)sender;
-(void)resetPressed: (id)sender;
-(void)gotoSitePressed: (id)sender;
-(void)gotoTravelPressed: (id)sender;

@end
