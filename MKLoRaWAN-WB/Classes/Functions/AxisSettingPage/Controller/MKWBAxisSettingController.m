//
//  MKWBAxisSettingController.m
//  MKLoRaWAN-WB_Example
//
//  Created by aa on 2021/5/27.
//  Copyright © 2021 aadyx2007@163.com. All rights reserved.
//

#import "MKWBAxisSettingController.h"

#import "MKWBAxisSettingDataModel.h"

@implementation MKWBAxisSettingController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKWBAxisSettingDataModel alloc] init];
    }
    return self;
}

@end
