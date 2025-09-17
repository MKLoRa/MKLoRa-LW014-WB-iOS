//
//  CBPeripheral+MKWBAdd.h
//  MKLoRaWAN-WB_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import <CoreBluetooth/CoreBluetooth.h>

NS_ASSUME_NONNULL_BEGIN

@interface CBPeripheral (MKWBAdd)

/// R
@property (nonatomic, strong, readonly)CBCharacteristic *wb_manufacturer;

/// R
@property (nonatomic, strong, readonly)CBCharacteristic *wb_deviceModel;

/// R
@property (nonatomic, strong, readonly)CBCharacteristic *wb_seriesNumber;

/// R
@property (nonatomic, strong, readonly)CBCharacteristic *wb_hardware;

/// R
@property (nonatomic, strong, readonly)CBCharacteristic *wb_software;

/// R
@property (nonatomic, strong, readonly)CBCharacteristic *wb_firmware;

#pragma mark - custom

/// W/N
@property (nonatomic, strong, readonly)CBCharacteristic *wb_password;

/// N
@property (nonatomic, strong, readonly)CBCharacteristic *wb_disconnectType;

/// W/N
@property (nonatomic, strong, readonly)CBCharacteristic *wb_custom;

/// N
@property (nonatomic, strong, readonly)CBCharacteristic *wb_log;

- (void)wb_updateCharacterWithService:(CBService *)service;

- (void)wb_updateCurrentNotifySuccess:(CBCharacteristic *)characteristic;

- (BOOL)wb_connectSuccess;

- (void)wb_setNil;

@end

NS_ASSUME_NONNULL_END
