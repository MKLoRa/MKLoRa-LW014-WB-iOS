//
//  MKWBAboutController.m
//  MKLoRaWAN-WB_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import "MKWBAboutController.h"

#import "MKMacroDefines.h"

#import "MKWBAboutModel.h"

@implementation MKWBAboutController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKWBAboutModel alloc] init];
    }
    return self;
}

#pragma mark - Subclass Override

- (UIImage *)aboutIconImage {
    return LOADICON(@"MKLoRaWAN-WB", @"MKWBAboutController", @"wb_aboutIcon.png");
}

- (UIImage *)bottomIconImage {
    return LOADICON(@"MKLoRaWAN-WB", @"MKWBAboutController", @"wb_aboutBottomIcon.png");
}

@end
