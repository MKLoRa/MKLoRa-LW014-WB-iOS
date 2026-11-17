//
//  MKWBMotionModeController.m
//  MKLoRaWAN-WB_Example
//
//  Created by aa on 2021/5/24.
//  Copyright © 2021 aadyx2007@163.com. All rights reserved.
//

#import "MKWBMotionModeController.h"

#import "MKWBMotionModeModel.h"

@implementation MKWBMotionModeController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKWBMotionModeModel alloc] init];
    }
    return self;
}

@end
