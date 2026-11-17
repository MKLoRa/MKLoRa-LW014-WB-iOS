//
//  MKWBLoRaAppSettingController.m
//  MKLoRaWAN-WB_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import "MKWBLoRaAppSettingController.h"

#import "MKWBLoRaAppSettingModel.h"

#import "MKWBMessageTypeController.h"

@implementation MKWBLoRaAppSettingController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKWBLoRaAppSettingModel alloc] init];
    }
    return self;
}

- (void)pushToMessageTypePage {
    MKWBMessageTypeController *vc = [[MKWBMessageTypeController alloc] init];
    [self.navigationController pushViewController:vc animated:YES];
}

- (void)viewDidLoad {
    [super viewDidLoad];
    [self.rightButton setImage:LOADICON(@"MKLoRaWAN-WB", @"MKWBLoRaAppSettingController", @"wb_slotSaveIcon.png") forState:UIControlStateNormal];
}

@end
