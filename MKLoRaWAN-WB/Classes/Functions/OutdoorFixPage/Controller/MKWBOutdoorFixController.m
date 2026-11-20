//
//  MKWBOutdoorFixController.m
//  MKLoRaWAN-WB_Example
//
//  Created by aa on 2024/7/5.
//  Copyright © 2024 lovexiaoxia. All rights reserved.
//

#import "MKWBOutdoorFixController.h"

#import "MKWBOutdoorFixModel.h"

@implementation MKWBOutdoorFixController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKWBOutdoorFixModel alloc] init];
    }
    return self;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    [self.rightButton setImage:LOADICON(@"MKLoRaWAN-WB", @"MKWBOutdoorFixController", @"wb_slotSaveIcon@2x.png") forState:UIControlStateNormal];
}

@end
