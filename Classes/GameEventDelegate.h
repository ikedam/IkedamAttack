//
//  GameEventProtocol.h
//  Attack
//
//  Created by minidam on 11/05/08.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import <UIKit/UIKit.h>


@protocol GameEventDelegate<NSObject>
@optional
- (void)gameSucceeded;
- (void)gameFailed;
- (void)gameAbort;

@end
