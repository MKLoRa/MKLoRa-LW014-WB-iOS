//
//  MKWBLoRaController.m
//  MKLoRaWAN-WB_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import "MKWBLoRaController.h"

#import "MKWBLoRaPageModel.h"
#import "MKLoRaApplicationController.h"

#import "MKWBLoRaAppSettingModel.h"
#import "MKWBLoRaSettingController.h"

@implementation MKWBLoRaController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKWBLoRaPageModel alloc] init];
    }
    return self;
}

#pragma mark - super method

- (void)leftButtonMethod {
    [[NSNotificationCenter defaultCenter] postNotificationName:@"mk_wb_popToRootViewControllerNotification" object:nil];
}

#pragma mark - Subclass Override

- (void)pushToLoRaSettingPage {
    MKWBLoRaSettingController *vc = [[MKWBLoRaSettingController alloc] init];
    [self.navigationController pushViewController:vc animated:YES];
}

- (void)pushToLoRaApplicationPage {
    MKLoRaApplicationController *vc = [[MKLoRaApplicationController alloc] init];
    vc.protocol = [[MKWBLoRaAppSettingModel alloc] init];
    [self.navigationController pushViewController:vc animated:YES];
}

@end
