//
//  MKWBAlarmFunctionModel.m
//  MKLoRaWAN-WB_Example
//
//  Created by aa on 2023/7/1.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import "MKWBAlarmFunctionModel.h"

#import "MKMacroDefines.h"

#import "MKWBInterface.h"
#import "MKWBInterface+MKWBConfig.h"

@interface MKWBAlarmFunctionModel ()

@property (nonatomic, strong)dispatch_queue_t readQueue;

@property (nonatomic, strong)dispatch_semaphore_t semaphore;

@end

@implementation MKWBAlarmFunctionModel

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.readQueue, ^{
        if (![self readAlarmTriggerMode:mk_wb_alarmType_alarm1]) {
            [self operationFailedBlockWithMsg:@"Read Alarm1 Trigger Mode Error" block:failedBlock];
            return;
        }
        if (![self readExitAlarmTime:mk_wb_alarmType_alarm1]) {
            [self operationFailedBlockWithMsg:@"Read Exit Alarm1 Time Error" block:failedBlock];
            return;
        }
        if (![self readStrategy:mk_wb_alarmType_alarm1]) {
            [self operationFailedBlockWithMsg:@"Read Alarm1 Strategy Error" block:failedBlock];
            return;
        }
        if (![self readReportInterval:mk_wb_alarmType_alarm1]) {
            [self operationFailedBlockWithMsg:@"Read Alarm1 Report Interval Error" block:failedBlock];
            return;
        }
        if (![self readNotifyAlarmStart:mk_wb_alarmType_alarm1]) {
            [self operationFailedBlockWithMsg:@"Read Notify Event On Alarm1 Start Error" block:failedBlock];
            return;
        }
        if (![self readNotifyAlarmEnd:mk_wb_alarmType_alarm1]) {
            [self operationFailedBlockWithMsg:@"Read Notify Event On Alarm1 End Error" block:failedBlock];
            return;
        }
        if (![self readAlarmTriggerMode:mk_wb_alarmType_alarm2]) {
            [self operationFailedBlockWithMsg:@"Read Alarm2 Trigger Mode Error" block:failedBlock];
            return;
        }
        if (![self readExitAlarmTime:mk_wb_alarmType_alarm2]) {
            [self operationFailedBlockWithMsg:@"Read Exit Alarm2 Time Error" block:failedBlock];
            return;
        }
        if (![self readStrategy:mk_wb_alarmType_alarm2]) {
            [self operationFailedBlockWithMsg:@"Read Alarm2 Strategy Error" block:failedBlock];
            return;
        }
        if (![self readReportInterval:mk_wb_alarmType_alarm2]) {
            [self operationFailedBlockWithMsg:@"Read Alarm2 Report Interval Error" block:failedBlock];
            return;
        }
        if (![self readNotifyAlarmStart:mk_wb_alarmType_alarm2]) {
            [self operationFailedBlockWithMsg:@"Read Notify Event On Alarm2 Start Error" block:failedBlock];
            return;
        }
        if (![self readNotifyAlarmEnd:mk_wb_alarmType_alarm2]) {
            [self operationFailedBlockWithMsg:@"Read Notify Event On Alarm2 End Error" block:failedBlock];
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
        if (![self checkParams]) {
            [self operationFailedBlockWithMsg:@"Opps！Save failed. Please check the input characters and try again." block:failedBlock];
            return;
        }
        if (![self configAlarmTriggerMode:mk_wb_alarmType_alarm1]) {
            [self operationFailedBlockWithMsg:@"Config Alarm1 Trigger Mode Error" block:failedBlock];
            return;
        }
        if (![self configExitAlarmTime:mk_wb_alarmType_alarm1]) {
            [self operationFailedBlockWithMsg:@"Config Exit Alarm1 Time Error" block:failedBlock];
            return;
        }
        if (![self configStrategy:mk_wb_alarmType_alarm1]) {
            [self operationFailedBlockWithMsg:@"Config Alarm1 Strategy Error" block:failedBlock];
            return;
        }
        if (![self configReportInterval:mk_wb_alarmType_alarm1]) {
            [self operationFailedBlockWithMsg:@"Config Alarm1 Report Interval Error" block:failedBlock];
            return;
        }
        if (![self configNotifyAlarmStart:mk_wb_alarmType_alarm1]) {
            [self operationFailedBlockWithMsg:@"Config Notify Event On Alarm1 Start Error" block:failedBlock];
            return;
        }
        if (![self configNotifyAlarmEnd:mk_wb_alarmType_alarm1]) {
            [self operationFailedBlockWithMsg:@"Config Notify Event On Alarm1 End Error" block:failedBlock];
            return;
        }
        if (![self configAlarmTriggerMode:mk_wb_alarmType_alarm2]) {
            [self operationFailedBlockWithMsg:@"Config Alarm2 Trigger Mode Error" block:failedBlock];
            return;
        }
        if (![self configExitAlarmTime:mk_wb_alarmType_alarm2]) {
            [self operationFailedBlockWithMsg:@"Config Exit Alarm2 Time Error" block:failedBlock];
            return;
        }
        if (![self configStrategy:mk_wb_alarmType_alarm2]) {
            [self operationFailedBlockWithMsg:@"Config Alarm2 Strategy Error" block:failedBlock];
            return;
        }
        if (![self configReportInterval:mk_wb_alarmType_alarm2]) {
            [self operationFailedBlockWithMsg:@"Config Alarm2 Report Interval Error" block:failedBlock];
            return;
        }
        if (![self configNotifyAlarmStart:mk_wb_alarmType_alarm2]) {
            [self operationFailedBlockWithMsg:@"Config Notify Event On Alarm2 Start Error" block:failedBlock];
            return;
        }
        if (![self configNotifyAlarmEnd:mk_wb_alarmType_alarm2]) {
            [self operationFailedBlockWithMsg:@"Config Notify Event On Alarm2 End Error" block:failedBlock];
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
- (BOOL)readAlarmTriggerMode:(mk_wb_alarmType)alarmType {
    __block BOOL success = NO;
    [MKWBInterface wb_readAlarmTriggerMode:alarmType sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        if (alarmType == mk_wb_alarmType_alarm1) {
            self.alarm1TriggerMode = [returnData[@"result"][@"mode"] integerValue];
        }else {
            self.alarm2TriggerMode = [returnData[@"result"][@"mode"] integerValue];
        }
        
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configAlarmTriggerMode:(mk_wb_alarmType)alarmType {
    mk_wb_alarmTriggerType mode = (alarmType == mk_wb_alarmType_alarm1 ? self.alarm1TriggerMode : self.alarm2TriggerMode);
    __block BOOL success = NO;
    [MKWBInterface wb_configAlarmTriggerMode:mode alarmType:alarmType sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readExitAlarmTime:(mk_wb_alarmType)alarmType {
    __block BOOL success = NO;
    [MKWBInterface wb_readAlarmExitTime:alarmType sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        if (alarmType == mk_wb_alarmType_alarm1) {
            self.exitAlarm1Time = returnData[@"result"][@"time"];
        }else {
            self.exitAlarm2Time = returnData[@"result"][@"time"];
        }
        
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configExitAlarmTime:(mk_wb_alarmType)alarmType {
    NSString *time = (alarmType == mk_wb_alarmType_alarm1 ? self.exitAlarm1Time : self.exitAlarm2Time);
    __block BOOL success = NO;
    [MKWBInterface wb_configAlarmExitTime:[time integerValue] alarmType:alarmType sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readStrategy:(mk_wb_alarmType)alarmType {
    __block BOOL success = NO;
    [MKWBInterface wb_readAlarmPositioningStrategy:alarmType sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        if (alarmType == mk_wb_alarmType_alarm1) {
            self.alarm1Strategy = [returnData[@"result"][@"strategy"] integerValue];
        }else {
            self.alarm2Strategy = [returnData[@"result"][@"strategy"] integerValue];
        }
        
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configStrategy:(mk_wb_alarmType)alarmType {
    mk_wb_positioningStrategy strategy = (alarmType == mk_wb_alarmType_alarm1 ? self.alarm1Strategy : self.alarm2Strategy);
    __block BOOL success = NO;
    [MKWBInterface wb_configAlarmPositioningStrategy:strategy alarmType:alarmType sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readReportInterval:(mk_wb_alarmType)alarmType {
    __block BOOL success = NO;
    [MKWBInterface wb_readAlarmReportInterval:alarmType sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        if (alarmType == mk_wb_alarmType_alarm1) {
            self.alarm1ReportInterval = returnData[@"result"][@"interval"];
        }else {
            self.alarm2ReportInterval = returnData[@"result"][@"interval"];
        }
        
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configReportInterval:(mk_wb_alarmType)alarmType {
    NSString *interval = (alarmType == mk_wb_alarmType_alarm1 ? self.alarm1ReportInterval : self.alarm2ReportInterval);
    __block BOOL success = NO;
    [MKWBInterface wb_configAlarmReportInterval:[interval integerValue] alarmType:alarmType sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readNotifyAlarmStart:(mk_wb_alarmType)alarmType {
    __block BOOL success = NO;
    [MKWBInterface wb_readAlarmEventStart:alarmType sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        if (alarmType == mk_wb_alarmType_alarm1) {
            self.alarm1Start = [returnData[@"result"][@"isOn"] boolValue];
        }else {
            self.alarm2Start = [returnData[@"result"][@"isOn"] boolValue];
        }
        
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configNotifyAlarmStart:(mk_wb_alarmType)alarmType {
    BOOL isOn = (alarmType == mk_wb_alarmType_alarm1 ? self.alarm1Start : self.alarm2Start);
    __block BOOL success = NO;
    [MKWBInterface wb_configAlarmEventStart:isOn alarmType:alarmType sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readNotifyAlarmEnd:(mk_wb_alarmType)alarmType {
    __block BOOL success = NO;
    [MKWBInterface wb_readAlarmEventEnd:alarmType sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        if (alarmType == mk_wb_alarmType_alarm1) {
            self.alarm1End = [returnData[@"result"][@"isOn"] boolValue];
        }else {
            self.alarm2End = [returnData[@"result"][@"isOn"] boolValue];
        }
        
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configNotifyAlarmEnd:(mk_wb_alarmType)alarmType {
    BOOL isOn = (alarmType == mk_wb_alarmType_alarm1 ? self.alarm1End : self.alarm2End);
    __block BOOL success = NO;
    [MKWBInterface wb_configAlarmEventEnd:isOn alarmType:alarmType sucBlock:^{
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
        NSError *error = [[NSError alloc] initWithDomain:@"AlarmFunctionParams"
                                                    code:-999
                                                userInfo:@{@"errorInfo":msg}];
        block(error);
    })
}

- (BOOL)checkParams {
    if (!ValidStr(self.exitAlarm1Time) || [self.exitAlarm1Time integerValue] < 5 || [self.exitAlarm1Time integerValue] > 15) {
        return NO;
    }
    if (!ValidStr(self.alarm1ReportInterval) || [self.alarm1ReportInterval integerValue] < 10 || [self.alarm1ReportInterval integerValue] > 600) {
        return NO;
    }
    if (!ValidStr(self.exitAlarm2Time) || [self.exitAlarm2Time integerValue] < 5 || [self.exitAlarm2Time integerValue] > 15) {
        return NO;
    }
    if (!ValidStr(self.alarm2ReportInterval) || [self.alarm2ReportInterval integerValue] < 10 || [self.alarm2ReportInterval integerValue] > 600) {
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
        _readQueue = dispatch_queue_create("AlarmFunctionQueue", DISPATCH_QUEUE_SERIAL);
    }
    return _readQueue;
}

@end
