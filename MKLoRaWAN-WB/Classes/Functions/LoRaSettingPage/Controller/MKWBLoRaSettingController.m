//
//  MKWBLoRaSettingController.m
//  MKLoRaWAN-WB_Example
//
//  Created by aa on 2021/5/21.
//  Copyright © 2021 aadyx2007@163.com. All rights reserved.
//

#import "MKWBLoRaSettingController.h"

#import "MKWBLoRaSettingModel.h"

@implementation MKWBLoRaSettingController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKWBLoRaSettingModel alloc] init];
    }
    return self;
}

@end
