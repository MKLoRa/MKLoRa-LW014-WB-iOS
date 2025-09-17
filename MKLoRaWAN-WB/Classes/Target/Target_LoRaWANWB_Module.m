//
//  Target_LoRaWANWB_Module.m
//  MKLoRaWAN-WB_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import "Target_LoRaWANWB_Module.h"

#import "MKWBScanController.h"

#import "MKWBAboutController.h"

@implementation Target_LoRaWANWB_Module

/// 扫描页面
- (UIViewController *)Action_LoRaWANWB_Module_ScanController:(NSDictionary *)params {
    return [[MKWBScanController alloc] init];
}

/// 关于页面
- (UIViewController *)Action_LoRaWANWB_Module_AboutController:(NSDictionary *)params {
    return [[MKWBAboutController alloc] init];
}

@end
