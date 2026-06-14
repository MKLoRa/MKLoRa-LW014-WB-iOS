//
//  MKWBPositionPageModel.m
//  MKLoRaWAN-WB_Example
//
//  Created by aa on 2024/12/7.
//  Copyright © 2024 lovexiaoxia. All rights reserved.
//

#import "MKWBPositionPageModel.h"

#import "MKMacroDefines.h"

#import "MKWBConnectModel.h"

#import "MKWBInterface.h"
#import "MKWBInterface+MKWBConfig.h"

@interface MKWBPositionPageModel ()

@property (nonatomic, strong)dispatch_queue_t readQueue;

@property (nonatomic, strong)dispatch_semaphore_t semaphore;

@end

@implementation MKWBPositionPageModel

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.readQueue, ^{
        if (![self readGpsLimitUploadStatus]) {
            [self operationFailedBlockWithMsg:@"Read Gps Limit Upload Status Error" block:failedBlock];
            return;
        }
        if (![self readBluetoothFix]) {
            [self operationFailedBlockWithMsg:@"Read Beacon Voltage Report in Bluetooth Fix Error" block:failedBlock];
            return;
        }
        if (![self readBluetoothFailureReport]) {
            [self operationFailedBlockWithMsg:@"Read BLE Failure Date Report Error" block:failedBlock];
            return;
        }
        if ([MKWBConnectModel shared].isV107) {
            if (![self readGNSSStatellite]) {
                [self operationFailedBlockWithMsg:@"Read GNSS Statellite Data Report When Fix Sucessful Error" block:failedBlock];
                return;
            }
        }
        
        moko_dispatch_main_safe(^{
            if (sucBlock) {
                sucBlock();
            }
        });
    });
}

- (void)configGpsLimitUploadStatus:(BOOL)isOn
                          sucBlock:(void (^)(void))sucBlock
                       failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.readQueue, ^{
        if (![self configGpsLimitUploadStatus:isOn]) {
            [self operationFailedBlockWithMsg:@"Config Gps Limit Upload Status Error" block:failedBlock];
            return;
        }
        moko_dispatch_main_safe(^{
            if (sucBlock) {
                sucBlock();
            }
        });
    });
}

- (void)configBeaconVoltageStatus:(BOOL)isOn
                         sucBlock:(void (^)(void))sucBlock
                      failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.readQueue, ^{
        if (![self configBluetoothFix:isOn]) {
            [self operationFailedBlockWithMsg:@"Config Beacon Voltage Report in Bluetooth Fix Error" block:failedBlock];
            return;
        }
        moko_dispatch_main_safe(^{
            if (sucBlock) {
                sucBlock();
            }
        });
    });
}

- (void)configBeaconFailureStatus:(BOOL)isOn
                         sucBlock:(void (^)(void))sucBlock
                      failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.readQueue, ^{
        if (![self configBluetoothFailureReport:isOn]) {
            [self operationFailedBlockWithMsg:@"Config BLE Failure Date Report Error" block:failedBlock];
            return;
        }
        moko_dispatch_main_safe(^{
            if (sucBlock) {
                sucBlock();
            }
        });
    });
}

- (void)configGPSGNSSStatelliteDataReportStatus:(BOOL)isOn
                                       sucBlock:(void (^)(void))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.readQueue, ^{
        if (![self configGNSSStatellite:isOn]) {
            [self operationFailedBlockWithMsg:@"Config BLE Failure Date Report Error" block:failedBlock];
            return;
        }
        moko_dispatch_main_safe(^{
            if (sucBlock) {
                sucBlock();
            }
        });
    });
}

#pragma mark - interface

- (BOOL)readGpsLimitUploadStatus {
    __block BOOL success = NO;
    [MKWBInterface wb_readGpsLimitUploadStatusWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.gpsExtremeMode = [returnData[@"result"][@"isOn"] boolValue];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configGpsLimitUploadStatus:(BOOL)isOn {
    __block BOOL success = NO;
    [MKWBInterface wb_configGpsLimitUploadStatus:isOn sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readBluetoothFix {
    __block BOOL success = NO;
    [MKWBInterface wb_readBeaconVoltageReportInBleFixWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.bleFix = [returnData[@"result"][@"isOn"] boolValue];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configBluetoothFix:(BOOL)isOn {
    __block BOOL success = NO;
    [MKWBInterface wb_configBeaconVoltageReportInBleFixStatus:isOn sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readBluetoothFailureReport {
    __block BOOL success = NO;
    [MKWBInterface wb_readBleFailureDateReportWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.bleFailure = [returnData[@"result"][@"isOn"] boolValue];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configBluetoothFailureReport:(BOOL)isOn {
    __block BOOL success = NO;
    [MKWBInterface wb_configBleFailureDateReport:isOn sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readGNSSStatellite {
    __block BOOL success = NO;
    [MKWBInterface wb_readGPSGNSSStatelliteDataReportStatusWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.GNSS = [returnData[@"result"][@"isOn"] boolValue];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configGNSSStatellite:(BOOL)isOn {
    __block BOOL success = NO;
    [MKWBInterface wb_configGPSGNSSStatelliteDataReportStatus:isOn sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

#pragma mark - private method
- (void)operationFailedBlockWithMsg:(NSString *)msg block:(void (^)(NSError *error))block {
    moko_dispatch_main_safe(^{
        NSError *error = [[NSError alloc] initWithDomain:@"PositioningStrategy"
                                                    code:-999
                                                userInfo:@{@"errorInfo":msg}];
        block(error);
    })
}

#pragma mark - getter
- (dispatch_semaphore_t)semaphore {
    if (!_semaphore) {
        _semaphore = dispatch_semaphore_create(0);
    }
    return _semaphore;
}

- (dispatch_queue_t)readQueue {
    if (!_readQueue) {
        _readQueue = dispatch_queue_create("PositioningStrategyQueue", DISPATCH_QUEUE_SERIAL);
    }
    return _readQueue;
}

@end
