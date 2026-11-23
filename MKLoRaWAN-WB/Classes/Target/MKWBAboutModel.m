//
//  MKWBAboutModel.m
//  MKLoRaWAN-WB_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import "MKWBAboutModel.h"

#import "MKMacroDefines.h"

@implementation MKWBAboutModel

- (instancetype)init {
    if (self = [super init]) {
        self.appName = @"LW014-WB";
        self.appVersionLabel = @"APP Version:1.0.2";
        self.firmwareLabel = @"FW Version:V1.0";
    }
    return self;
}

- (UIImage *)aboutIcon {
    return LOADICON(@"MKLoRaWAN-WB", @"MKWBAboutModel", @"wb_aboutIcon.png");
}

- (UIImage *)bottomIcon {
    return LOADICON(@"MKLoRaWAN-WB", @"MKWBAboutModel", @"wb_aboutBottomIcon.png");
}

@end
