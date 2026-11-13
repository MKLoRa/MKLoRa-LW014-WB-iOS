//
//  MKWBFilterByRawDataController.m
//  MKLoRaWAN-WB_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import "MKWBFilterByRawDataController.h"
#import "MKFilterByRawDataController.h"
#import "MKWBFilterByRawDataModel.h"

@implementation MKWBFilterByRawDataController

- (instancetype)init {
    MKWBFilterByRawDataModel *model = [[MKWBFilterByRawDataModel alloc] init];
    self = [super initWithProtocol:model];
    return self;
}

@end
