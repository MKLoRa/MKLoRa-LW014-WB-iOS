//
//  CBPeripheral+MKWBAdd.m
//  MKLoRaWAN-WB_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import "CBPeripheral+MKWBAdd.h"

#import <objc/runtime.h>

static const char *wb_manufacturerKey = "wb_manufacturerKey";
static const char *wb_seriesNumberKey = "wb_seriesNumberKey";
static const char *wb_deviceModelKey = "wb_deviceModelKey";
static const char *wb_hardwareKey = "wb_hardwareKey";
static const char *wb_softwareKey = "wb_softwareKey";
static const char *wb_firmwareKey = "wb_firmwareKey";

static const char *wb_passwordKey = "wb_passwordKey";
static const char *wb_disconnectTypeKey = "wb_disconnectTypeKey";
static const char *wb_customKey = "wb_customKey";
static const char *wb_logKey = "wb_logKey";

static const char *wb_passwordNotifySuccessKey = "wb_passwordNotifySuccessKey";
static const char *wb_disconnectTypeNotifySuccessKey = "wb_disconnectTypeNotifySuccessKey";
static const char *wb_customNotifySuccessKey = "wb_customNotifySuccessKey";

@implementation CBPeripheral (MKWBAdd)

- (void)wb_updateCharacterWithService:(CBService *)service {
    NSArray *characteristicList = service.characteristics;
    if ([service.UUID isEqual:[CBUUID UUIDWithString:@"180A"]]) {
        //设备信息
        for (CBCharacteristic *characteristic in characteristicList) {
            if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"2A24"]]) {
                objc_setAssociatedObject(self, &wb_deviceModelKey, characteristic, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
            }else if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"2A25"]]) {
                objc_setAssociatedObject(self, &wb_seriesNumberKey, characteristic, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
            }else if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"2A26"]]) {
                objc_setAssociatedObject(self, &wb_firmwareKey, characteristic, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
            }else if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"2A27"]]) {
                objc_setAssociatedObject(self, &wb_hardwareKey, characteristic, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
            }else if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"2A28"]]) {
                objc_setAssociatedObject(self, &wb_softwareKey, characteristic, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
            }else if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"2A29"]]) {
                objc_setAssociatedObject(self, &wb_manufacturerKey, characteristic, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
            }
        }
        return;
    }
    if ([service.UUID isEqual:[CBUUID UUIDWithString:@"AA00"]]) {
        //自定义
        for (CBCharacteristic *characteristic in characteristicList) {
            if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"AA00"]]) {
                objc_setAssociatedObject(self, &wb_passwordKey, characteristic, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
                [self setNotifyValue:YES forCharacteristic:characteristic];
            }else if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"AA01"]]) {
                objc_setAssociatedObject(self, &wb_disconnectTypeKey, characteristic, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
                [self setNotifyValue:YES forCharacteristic:characteristic];
            }else if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"AA02"]]) {
                objc_setAssociatedObject(self, &wb_customKey, characteristic, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
                [self setNotifyValue:YES forCharacteristic:characteristic];
            }else if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"AA04"]]) {
                objc_setAssociatedObject(self, &wb_logKey, characteristic, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
            }
        }
        return;
    }
}

- (void)wb_updateCurrentNotifySuccess:(CBCharacteristic *)characteristic {
    if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"AA00"]]) {
        objc_setAssociatedObject(self, &wb_passwordNotifySuccessKey, @(YES), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        return;
    }
    if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"AA01"]]) {
        objc_setAssociatedObject(self, &wb_disconnectTypeNotifySuccessKey, @(YES), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        return;
    }
    if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"AA02"]]) {
        objc_setAssociatedObject(self, &wb_customNotifySuccessKey, @(YES), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        return;
    }
}

- (BOOL)wb_connectSuccess {
    if (![objc_getAssociatedObject(self, &wb_customNotifySuccessKey) boolValue] || ![objc_getAssociatedObject(self, &wb_passwordNotifySuccessKey) boolValue] || ![objc_getAssociatedObject(self, &wb_disconnectTypeNotifySuccessKey) boolValue]) {
        return NO;
    }
    if (!self.wb_manufacturer || !self.wb_deviceModel || !self.wb_hardware || !self.wb_software || !self.wb_firmware) {
        return NO;
    }
    if (!self.wb_password || !self.wb_disconnectType || !self.wb_custom || !self.wb_log) {
        return NO;
    }
    return YES;
}

- (void)wb_setNil {
    objc_setAssociatedObject(self, &wb_manufacturerKey, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    objc_setAssociatedObject(self, &wb_seriesNumberKey, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    objc_setAssociatedObject(self, &wb_deviceModelKey, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    objc_setAssociatedObject(self, &wb_hardwareKey, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    objc_setAssociatedObject(self, &wb_softwareKey, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    objc_setAssociatedObject(self, &wb_firmwareKey, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    
    objc_setAssociatedObject(self, &wb_passwordKey, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    objc_setAssociatedObject(self, &wb_disconnectTypeKey, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    objc_setAssociatedObject(self, &wb_customKey, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    objc_setAssociatedObject(self, &wb_logKey, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    
    objc_setAssociatedObject(self, &wb_passwordNotifySuccessKey, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    objc_setAssociatedObject(self, &wb_disconnectTypeNotifySuccessKey, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    objc_setAssociatedObject(self, &wb_customNotifySuccessKey, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}

#pragma mark - getter

- (CBCharacteristic *)wb_manufacturer {
    return objc_getAssociatedObject(self, &wb_manufacturerKey);
}

- (CBCharacteristic *)wb_seriesNumber {
    return objc_getAssociatedObject(self, &wb_seriesNumberKey);
}

- (CBCharacteristic *)wb_deviceModel {
    return objc_getAssociatedObject(self, &wb_deviceModelKey);
}

- (CBCharacteristic *)wb_hardware {
    return objc_getAssociatedObject(self, &wb_hardwareKey);
}

- (CBCharacteristic *)wb_software {
    return objc_getAssociatedObject(self, &wb_softwareKey);
}

- (CBCharacteristic *)wb_firmware {
    return objc_getAssociatedObject(self, &wb_firmwareKey);
}

- (CBCharacteristic *)wb_password {
    return objc_getAssociatedObject(self, &wb_passwordKey);
}

- (CBCharacteristic *)wb_disconnectType {
    return objc_getAssociatedObject(self, &wb_disconnectTypeKey);
}

- (CBCharacteristic *)wb_custom {
    return objc_getAssociatedObject(self, &wb_customKey);
}

- (CBCharacteristic *)wb_log {
    return objc_getAssociatedObject(self, &wb_logKey);
}

@end
