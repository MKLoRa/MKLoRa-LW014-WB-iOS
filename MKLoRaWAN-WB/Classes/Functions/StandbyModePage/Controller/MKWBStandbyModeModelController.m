//
//  MKWBStandbyModeModelController.m
//  MKLoRaWAN-WB_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import "MKWBStandbyModeModelController.h"

#import "MKWBStandbyModeModel.h"

@implementation MKWBStandbyModeModelController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKWBStandbyModeModel alloc] init];
    }
    return self;
}

@end
