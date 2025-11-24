//
//  PreferenceController.m
//  Attack
//
//  Created by minidam on 11/05/28.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import "PreferenceController.h"

@interface PreferenceController ();

@property(retain) UITableViewCell* storyTypeCell;
@property(retain) UISegmentedControl* storyTypeControl;
@property(retain) UITableViewCell* stampTypeCell;
@property(retain) UISegmentedControl* stampTypeControl;
@property(retain) UIImageView* stampImageView;
@property(retain) UITableViewCell* gameResetCell;
@property(retain) UITableViewCell* gotoSiteCell;
@property(retain) UITableViewCell* gotoTravelCell;
@property(retain,readwrite) UIView* view;
@property(retain) NSArray* cellGroupList;

- (void)stampTypeChanged;
- (void)buildCellGroup;

@end

@implementation PreferenceController

@synthesize storyTypeCell=storyTypeCell_;
@synthesize storyTypeControl=storyTypeControl_;
@synthesize stampTypeCell=stampTypeCell_;
@synthesize stampTypeControl=stampTypeControl_;
@synthesize stampImageView=stampImageView_;
@synthesize gameResetCell=gameResetCell_;
@synthesize gotoSiteCell=gotoSiteCell_;
@synthesize gotoTravelCell=gotoTravelCell_;
@synthesize view=view_;
@synthesize preference=preference_;
@synthesize cellGroupList=cellGroupList_;
@synthesize delegate=delegate_;

-(id)initFromNib{
	if((self = [self init]) != nil){
		[[NSBundle mainBundle] loadNibNamed: @"PreferenceController"
									  owner: self
									options: nil
		 ];
		[self.stampTypeControl addTarget: self
								  action: @selector(stampTypeChanged)
						forControlEvents: UIControlEventValueChanged
		 ];
		[self buildCellGroup];
	}
	return self;
}

-(void)buildCellGroup{
	self.cellGroupList = [NSArray arrayWithObjects:
						  [TableViewCellGroup cellGroupTitle: @"おはなし"
													   cells: [TableViewCell cellFor: self.storyTypeCell],
															  nil
						   ],
						  [TableViewCellGroup cellGroupTitle: @"はんこ"
										 footerView: self.stampImageView
													   cells: [TableViewCell cellFor: self.stampTypeCell],
															  nil
						   ],
						  [TableViewCellGroup cellGroupTitle: nil
													   cells: [TableViewCell cellFor: self.gotoSiteCell didClicked: @selector(gotoSitePressed:)],
															  [TableViewCell cellFor: self.gotoTravelCell didClicked: @selector(gotoTravelPressed:)],
															  nil
						   ],
						  /*
						  [TableViewCellGroup cellGroupTitle: @"ゲームデータ"
													   cells: [TableViewCell cellFor: self.gameResetCell didClicked: @selector(resetPressed:)],
															  nil
						   ],
						   */
						  nil
						  ];
}

-(void)dealloc{
	self.delegate = nil;
	self.storyTypeCell = nil;
	self.storyTypeControl = nil;
	self.stampTypeCell = nil;
	self.stampTypeControl = nil;
	self.stampImageView = nil;
	self.gameResetCell = nil;
	self.gotoSiteCell = nil;
	self.gotoTravelCell = nil;
	self.view = nil;
	self.preference = nil;
	self.cellGroupList = nil;
	
	[super dealloc];
}

-(void)setPreference:(Preference *)preference{
	if(preference_ != preference){
		[preference_ release];
		preference_ = preference;
		[preference_ retain];
	}
	self.storyTypeControl.selectedSegmentIndex = self.preference.storyType;
	self.stampTypeControl.selectedSegmentIndex = self.preference.stampType;
	
	[self stampTypeChanged];
}

- (void)stampTypeChanged{
	UIImage* image = [UIImage imageNamed: [Preference stampImageNameOf: self.stampTypeControl.selectedSegmentIndex]];
	self.stampImageView.image = image;
}

-(IBAction)donePressed: (id)sender{
	self.preference.storyType = self.storyTypeControl.selectedSegmentIndex;
	self.preference.stampType = self.stampTypeControl.selectedSegmentIndex;
	// ビューの削除処理は親側で実施する。
	//[self.view removeFromSuperview];
	[self.delegate didPreferenceFinished];
}

-(void)resetPressed: (id)sender{
	/*
	UIAlertView* alertView = [[[UIAlertView alloc] initWithTitle: @"イケダム襲来"
														 message: @"開発中"
														delegate: nil
											   cancelButtonTitle: @"OK"
											   otherButtonTitles: nil
							   ] autorelease];
	[alertView show];
	 */
	NSUserDefaults* defaults = [NSUserDefaults standardUserDefaults];
	[defaults removeVolatileDomainForName: NSRegistrationDomain];
	
	[self.preference loadPreference];
	self.preference = self.preference;
}

-(void)gotoSitePressed: (id)sender{
	[[UIApplication sharedApplication] openURL: [NSURL URLWithString: @"http://iapp.ikedam.jp/attack/"]];
}

-(void)gotoTravelPressed: (id)sender{
	[[UIApplication sharedApplication] openURL: [NSURL URLWithString: @"http://www.ikedam.jp/"]];
}

// セクション数
- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView{
	return [self.cellGroupList count];
}

// テーブルに表示する行数
- (NSInteger)tableView:(UITableView *)tableView
 numberOfRowsInSection:(NSInteger)section{
	if(section < 0 || [self.cellGroupList count] <= section){
		return 0;
	}
	TableViewCellGroup* cellGroup = [self.cellGroupList objectAtIndex: section];
	return [cellGroup.cellList count];
}

// タイトル
- (NSString *)tableView:(UITableView *)tableView
titleForHeaderInSection:(NSInteger)section{
	TableViewCellGroup* cellGroup = [self.cellGroupList objectAtIndex: section];
	return cellGroup.title;
}

// フッタ
- (UIView *)tableView:(UITableView *)tableView
viewForFooterInSection:(NSInteger)section{
	TableViewCellGroup* cellGroup = [self.cellGroupList objectAtIndex: section];
	return cellGroup.footerView;
}

// フッタの高さ
-  (CGFloat)tableView:(UITableView *)tableView
heightForFooterInSection:(NSInteger)section{
	TableViewCellGroup* cellGroup = [self.cellGroupList objectAtIndex: section];
	return (cellGroup.footerView != nil)?cellGroup.footerView.frame.size.height:0;
}

// 表示するセル
- (UITableViewCell *)tableView:(UITableView *)tableView
		 cellForRowAtIndexPath:(NSIndexPath *)indexPath{
	NSInteger section  = indexPath.section;
	NSInteger index = indexPath.row;
	
	TableViewCellGroup* cellGroup = [self.cellGroupList objectAtIndex: section];
	TableViewCell* cell = [cellGroup.cellList objectAtIndex: index];
	return cell.cell;
}

// セル押下時の処理
- (void)tableView:(UITableView *)tableView
didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
	NSInteger section  = indexPath.section;
	NSInteger index = indexPath.row;
	
	TableViewCellGroup* cellGroup = [self.cellGroupList objectAtIndex: section];
	TableViewCell* cell = [cellGroup.cellList objectAtIndex: index];
	if(cell.didClicked != nil){
		[self performSelector: cell.didClicked
				   withObject: cell
		 ];
		[tableView deselectRowAtIndexPath: indexPath animated: YES];
	}else{
		// デフォルトの挙動
		[tableView deselectRowAtIndexPath: indexPath animated: YES];
	}
}

@end
