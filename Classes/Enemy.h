//
//  Enemy.h
//  Attack
//
//  Created by minidam on 11/04/17.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <QuartzCore/QuartzCore.h>

enum EnemyStatus {
	kEnemyStatusEmpty,
	kEnemyStatusStep1,
	kEnemyStatusStep2,
	kEnemyStatusHideStep1,
	kEnemyStatusHideStep2,
};

@interface Enemy : NSObject {
@private
	CALayer* mainLayer_;
	CALayer* step1Layer_;
	CALayer* step2Layer_;
	Enemy* priorEnemy_;
	Enemy* nextEnemy_;
	enum EnemyStatus status_;
	NSInteger hits_;
	NSInteger phase_;
	NSInteger showSpan_;
	NSInteger hideSpan_;
}

@property(readonly) CGPoint position;
@property(assign) Enemy* priorEnemy;
@property(assign) Enemy* nextEnemy;
@property(assign) NSInteger hits;	// のこりHP
@property(assign) NSInteger showSpan;
@property(assign) NSInteger hideSpan;

- (id)initWithLayer: (CALayer*)layer x: (int)x y: (int)y;
- (void)insertPriorEnemy: (Enemy*)newPriorEnemy;
- (BOOL)stepLeft;
- (BOOL)stepRight;
- (BOOL)stepDown;
- (void)remove;

- (CGRect)hitRect;

@end
