//
//  MKWBBleFixDataModel.m
//  MKLoRaWAN-WB_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import "MKWBBleFixDataModel.h"

#import <UIKit/UIKit.h>

#import "MKMacroDefines.h"

#import "MKFilterByMacController.h"
#import "MKFilterByAdvNameController.h"
#import "MKFilterByRawDataController.h"

#import "MKWBInterface.h"
#import "MKWBInterface+MKWBConfig.h"

#import "MKWBFilterByMacModel.h"
#import "MKWBFilterByAdvNameModel.h"
#import "MKWBFilterByRawDataModel.h"

@interface MKWBBleFixDataModel ()

@property (nonatomic, strong)dispatch_queue_t readQueue;

@property (nonatomic, strong)dispatch_semaphore_t semaphore;

@end

@implementation MKWBBleFixDataModel

- (instancetype)init {
    self = [super init];
    if (self) {
        _pageTitle = @"Bluetooth Fix";
        _saveIconName = @"wb_slotSaveIcon";
    }
    return self;
}

#pragma mark - MKFilterBleFixProtocol

#pragma mark - section0 text field callbacks

- (void)timeoutTextFieldValueChanged:(NSString *)value {
    self.timeout = value;
}

- (void)numberOfMACTextFieldValueChanged:(NSString *)value {
    self.number = value;
}

#pragma mark - section1 filter relationship callbacks

- (NSArray<NSString *> *)priorityDataList {
    return @[@"Time Priority", @"RSSI Priority"];
}

/// WB 没有 PHY 接口，但 Protocol 要求实现；返回一个占位数组
- (NSArray<NSString *> *)phyDataList {
    return @[@"1M PHY (BLE 4.x)",
             @"1M PHY (BLE 5)",
             @"1M PHY (BLE 4.x + BLE 5)",
             @"Coded PHY(BLE 5)"];
}

- (void)priorityChanged:(NSInteger)dataListIndex {
    self.priority = dataListIndex;
}

/// WB 没有 PHY 接口，空实现
- (void)phyChanged:(NSInteger)dataListIndex {
    self.phy = dataListIndex;
}

#pragma mark - section2 slider callback

- (void)rssiSliderValueChanged:(NSInteger)value {
    self.rssi = value;
}

#pragma mark - section3 filter relationship callback

- (NSArray<NSString *> *)relationshipDataList {
    return @[@"Null",
             @"Only MAC",
             @"Only ADV Name",
             @"Only Raw Data",
             @"ADV Name & Raw Data",
             @"MAC & ADV Name & Raw Data",
             @"ADV Name | Raw Data"];
}

- (void)relationshipChanged:(NSInteger)dataListIndex {
    self.relationship = dataListIndex;
}

#pragma mark - section4 push controllers

- (void)pushFilterByMACControllerWithNav:(UINavigationController *)nav {
    MKFilterByMacController *vc = [[MKFilterByMacController alloc] init];
    MKWBFilterByMacModel *model = [[MKWBFilterByMacModel alloc] init];
    model.pageTitle = @"Filter by MAC";
    vc.protocol = model;
    [nav pushViewController:vc animated:YES];
}

- (void)pushFilterByAdvNameControllerWithNav:(UINavigationController *)nav {
    MKFilterByAdvNameController *vc = [[MKFilterByAdvNameController alloc] init];
    MKWBFilterByAdvNameModel *model = [[MKWBFilterByAdvNameModel alloc] init];
    model.pageTitle = @"Filter by ADV Name";
    vc.protocol = model;
    [nav pushViewController:vc animated:YES];
}

- (void)pushFilterByRawDataControllerWithNav:(UINavigationController *)nav {
    MKWBFilterByRawDataModel *model = [[MKWBFilterByRawDataModel alloc] init];
    MKFilterByRawDataController *vc = [[MKFilterByRawDataController alloc] initWithProtocol:model];
    [nav pushViewController:vc animated:YES];
}

#pragma mark - section5: WB 没有 Report Contents

- (BOOL)hasPayloadContentsSection {
    return NO;
}

- (NSString *)payloadContentsTitle {
    return @"";
}

- (void)pushPayloadContentsControllerWithNav:(UINavigationController *)nav {
    // WB 不支持 section5
}

#pragma mark - interface

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.readQueue, ^{
        if (![self readBlePositioningTimeout]) {
            [self operationFailedBlockWithMsg:@"Read Timeout Error" block:failedBlock];
            return;
        }
        if (![self readBlePositioningMac]) {
            [self operationFailedBlockWithMsg:@"Read Number Error" block:failedBlock];
            return;
        }
        if (![self readBlePriority]) {
            [self operationFailedBlockWithMsg:@"Read Ble Priority Error" block:failedBlock];
            return;
        }
        if (![self readFilterRssi]) {
            [self operationFailedBlockWithMsg:@"Read Filter Rssi Error" block:failedBlock];
            return;
        }
        if (![self readFilterRelationship]) {
            [self operationFailedBlockWithMsg:@"Read Filter Relationship Error" block:failedBlock];
            return;
        }
        moko_dispatch_main_safe(^{
            if (sucBlock) {
                sucBlock();
            }
        });
    });
}

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.readQueue, ^{
        if (![self validParams]) {
            [self operationFailedBlockWithMsg:@"Opps！Save failed. Please check the input characters and try again." block:failedBlock];
            return;
        }
        if (![self configBlePositioningTimeout]) {
            [self operationFailedBlockWithMsg:@"Config Timeout Error" block:failedBlock];
            return;
        }
        if (![self configBlePositioningMac]) {
            [self operationFailedBlockWithMsg:@"Config Number Error" block:failedBlock];
            return;
        }
        if (![self configBlePriority]) {
            [self operationFailedBlockWithMsg:@"Config Ble Priority Error" block:failedBlock];
            return;
        }
        if (![self configFilterRssi]) {
            [self operationFailedBlockWithMsg:@"Config Filter Rssi Error" block:failedBlock];
            return;
        }
        if (![self configFilterRelationship]) {
            [self operationFailedBlockWithMsg:@"Config Filter Relationship Error" block:failedBlock];
            return;
        }
        moko_dispatch_main_safe(^{
            if (sucBlock) {
                sucBlock();
            }
        });
    });
}

#pragma mark - private read methods

- (BOOL)readBlePositioningTimeout {
    __block BOOL success = NO;
    [MKWBInterface wb_readBlePositioningTimeoutWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.timeout = returnData[@"result"][@"timeout"];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configBlePositioningTimeout {
    __block BOOL success = NO;
    [MKWBInterface wb_configBlePositioningTimeout:[self.timeout integerValue] sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readBlePositioningMac {
    __block BOOL success = NO;
    [MKWBInterface wb_readBlePositioningNumberOfMacWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.number = returnData[@"result"][@"number"];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configBlePositioningMac {
    __block BOOL success = NO;
    [MKWBInterface wb_configBlePositioningNumberOfMac:[self.number integerValue] sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readBlePriority {
    __block BOOL success = NO;
    [MKWBInterface wb_readBluetoothFixMechanismWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.priority = [returnData[@"result"][@"priority"] integerValue];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configBlePriority {
    __block BOOL success = NO;
    [MKWBInterface wb_configBluetoothFixMechanism:self.priority sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readFilterRssi {
    __block BOOL success = NO;
    [MKWBInterface wb_readRssiFilterValueWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.rssi = [returnData[@"result"][@"rssi"] integerValue];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configFilterRssi {
    __block BOOL success = NO;
    [MKWBInterface wb_configRssiFilterValue:self.rssi sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readFilterRelationship {
    __block BOOL success = NO;
    [MKWBInterface wb_readFilterRelationshipWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.relationship = [returnData[@"result"][@"relationship"] integerValue];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configFilterRelationship {
    __block BOOL success = NO;
    [MKWBInterface wb_configFilterRelationship:self.relationship sucBlock:^{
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
        NSError *error = [[NSError alloc] initWithDomain:@"BleFixParams"
                                                    code:-999
                                                userInfo:@{@"errorInfo":msg}];
        block(error);
    })
}

- (BOOL)validParams {
    if (!ValidStr(self.timeout) || [self.timeout integerValue] < 1 || [self.timeout integerValue] > 10) {
        return NO;
    }
    if (!ValidStr(self.number) || [self.number integerValue] < 1 || [self.number integerValue] > 25) {
        return NO;
    }
    if (self.rssi < -127 || self.rssi > 0) {
        return NO;
    }
    return YES;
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
        _readQueue = dispatch_queue_create("BleFixQueue", DISPATCH_QUEUE_SERIAL);
    }
    return _readQueue;
}

@end
