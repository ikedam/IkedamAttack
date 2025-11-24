/*
 *  Constatns.h
 *  Attack
 *
 *  Created by minidam on 11/04/29.
 *  Copyright 2011 __MyCompanyName__. All rights reserved.
 *
 */


#define kMainTick 0.01f

#define kScreenWidth 320
#define kScreenHeight 410

#define kScorebarWidth kScreenWidth
#define kScorebarHeight 30
#define kItembarWidth kScreenWidth
#define kItembarHeight 35

#define kStageWidth kScreenWidth
#define kStageHeight (kScreenHeight - kScorebarHeight - kItembarHeight)
	/* 345 */

#define kShooterWidth  40
#define kShooterHeight 45
#define kShooterStep 5
#define kShooterTop (kStageHeight - kShooterHeight)
	/* 300 */
#define kShooterLeftMost 0
#define kShooterRightMost (kStageWidth - kShooterWidth)
#define kShooterWait 5
#define kShooterEatFrames 3


#define kEnemyTop 0
#define kEnemyLeft 0
#define kEnemyXDist 50
#define kEnemyYDist 50
#define kEnemyRows  4
#define kEnemyCols  5
#define kEnemyWidth  45
#define kEnemyHeight 47
#define kEnemyStep 5
#define kEnemyDownStep 25
#define kEnemyLeftMost 0
#define kEnemyRightMost (kStageWidth - kEnemyWidth)
#define kEnemyDownMost (kShooterTop - kEnemyYDist + kEnemyDownStep)
#define kEnemyWait 5

#define kShotWidth 20
#define kShotHeight 20
#define kShotStep 5
#define kShotTopMost (0 - kShotHeight)
#define kShotWait 3
#define kShotLeftMost 0
#define kShotRightMost (kStageWidth - kShotWidth)

#define kItemWait 3
#define kItemStep 5
#define kItemTop -30
#define kItemBottomMost kStageHeight
