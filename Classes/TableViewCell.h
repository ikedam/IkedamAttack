//
//  TableViewCell.h
//  Attack
//
//  Created by minidam on 11/05/29.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import <UIKit/UIKit.h>


@interface TableViewCell : NSObject {
@private
	UITableViewCell* cell_;
	SEL didClicked_;
}

@property(retain, readonly) UITableViewCell* cell;
@property(assign, readonly) SEL didClicked;

+(id)cellFor: (UITableViewCell*)cell;
+(id)cellFor: (UITableViewCell*)cell didClicked: (SEL)didClicked;

@end
