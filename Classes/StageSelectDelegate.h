//
//  StageSelectDelegate.h
//  Attack
//
//  Created by minidam on 11/05/08.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "Stage.h"


@protocol StageSelectDelegate

-(void)stageSelected: (Stage*)stage;
-(void)stageCanceled;


@end
