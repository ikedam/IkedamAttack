//
//  AttackAppDelegate.h
//  Attack
//
//  Created by minidam on 11/04/17.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import <UIKit/UIKit.h>

@class AttackViewController;

@interface AttackAppDelegate : NSObject <UIApplicationDelegate> {
    UIWindow *window;
    AttackViewController *viewController;
}

@property (nonatomic, retain) IBOutlet UIWindow *window;
@property (nonatomic, retain) IBOutlet AttackViewController *viewController;

@end

