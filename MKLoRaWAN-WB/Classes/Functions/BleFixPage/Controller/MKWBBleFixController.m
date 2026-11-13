//
//  MKWBBleFixController.m
//  MKLoRaWAN-WB_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import "MKWBBleFixController.h"
#import "MKFilterBleFixController.h"
#import "MKWBBleFixDataModel.h"

@implementation MKWBBleFixController

- (instancetype)init {
    MKWBBleFixDataModel *model = [[MKWBBleFixDataModel alloc] init];
    self = [super initWithProtocol:model];
    return self;
}

@end
