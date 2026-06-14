//
//  MKWBAlarmFunctionV107Model.m
//  MKLoRaWAN-WB_Example
//
//  Created by aa on 2026/6/13.
//  Copyright © 2026 lovexiaoxia. All rights reserved.
//

#import "MKWBAlarmFunctionV107Model.h"

#import "MKMacroDefines.h"

#import "MKWBInterface.h"
#import "MKWBInterface+MKWBConfig.h"

@interface MKWBAlarmFunctionV107Model ()

@property (nonatomic, strong)dispatch_queue_t readQueue;

@property (nonatomic, strong)dispatch_semaphore_t semaphore;

@property (nonatomic, assign)NSInteger alarmType;

@end

@implementation MKWBAlarmFunctionV107Model

- (instancetype)initWithAlarmType:(NSInteger)alarmType {
    if (self = [super init]) {
        self.alarmType = alarmType;
    }
    return self;
}

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.readQueue, ^{
        if (![self readAlarmTriggerMode]) {
            [self operationFailedBlockWithMsg:@"Read Alarm Trigger Mode Error" block:failedBlock];
            return;
        }
        if (![self readExitAlarmTime]) {
            [self operationFailedBlockWithMsg:@"Read Exit Alarm Time Error" block:failedBlock];
            return;
        }
        if (![self readStrategy]) {
            [self operationFailedBlockWithMsg:@"Read Alarm Strategy Error" block:failedBlock];
            return;
        }
        if (![self readLogic]) {
            [self operationFailedBlockWithMsg:@"Read Alarm Reporting Data Logic Error" block:failedBlock];
            return;
        }
        if (![self readNotifyAlarmStart]) {
            [self operationFailedBlockWithMsg:@"Read Notify Event On Alarm Start Error" block:failedBlock];
            return;
        }
        if (![self readNotifyAlarmEnd]) {
            [self operationFailedBlockWithMsg:@"Read Notify Event On Alarm End Error" block:failedBlock];
            return;
        }
        if (![self readContinuousReportInterval]) {
            [self operationFailedBlockWithMsg:@"Read Continuous Alarm Report Interval Error" block:failedBlock];
            return;
        }
        if (![self readEXitByReportMaxCount]) {
            [self operationFailedBlockWithMsg:@"Read EXit By Report Max Count Error" block:failedBlock];
            return;
        }
        if (![self readExitByReportMaxInterval]) {
            [self operationFailedBlockWithMsg:@"Read Exit By Report Max Interval Error" block:failedBlock];
            return;
        }
        if (![self readExitByAlarmDuration]) {
            [self operationFailedBlockWithMsg:@"Read Exit By Alarm Duration Error" block:failedBlock];
            return;
        }
        if (![self readExitByAlarmReportInterval]) {
            [self operationFailedBlockWithMsg:@"Read Exit By Alarm Report Interval Error" block:failedBlock];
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
        if (![self configAlarmTriggerMode]) {
            [self operationFailedBlockWithMsg:@"Config Alarm Trigger Mode Error" block:failedBlock];
            return;
        }
        if (![self configExitAlarmTime]) {
            [self operationFailedBlockWithMsg:@"Config Exit Alarm Time Error" block:failedBlock];
            return;
        }
        if (![self configStrategy]) {
            [self operationFailedBlockWithMsg:@"Config Alarm Strategy Error" block:failedBlock];
            return;
        }
        if (![self configLogic]) {
            [self operationFailedBlockWithMsg:@"Config Alarm Reporting Data Logic Error" block:failedBlock];
            return;
        }
        if (![self configNotifyAlarmStart]) {
            [self operationFailedBlockWithMsg:@"Config Notify Event On Alarm Start Error" block:failedBlock];
            return;
        }
        if (![self configNotifyAlarmEnd]) {
            [self operationFailedBlockWithMsg:@"Config Notify Event On Alarm End Error" block:failedBlock];
            return;
        }
        if (![self configContinuousReportInterval]) {
            [self operationFailedBlockWithMsg:@"Config Continuous Alarm Report Interval Error" block:failedBlock];
            return;
        }
        if (![self configEXitByReportMaxCount]) {
            [self operationFailedBlockWithMsg:@"Config EXit By Report Max Count Error" block:failedBlock];
            return;
        }
        if (![self configExitByReportMaxInterval]) {
            [self operationFailedBlockWithMsg:@"Config EXit By Report Max Interval Error" block:failedBlock];
            return;
        }
        if (![self configExitByAlarmDuration]) {
            [self operationFailedBlockWithMsg:@"Config Exit By Alarm Duration Error" block:failedBlock];
            return;
        }
        if (![self configExitByAlarmReportInterval]) {
            [self operationFailedBlockWithMsg:@"Config Exit By Alarm Report Interval Error" block:failedBlock];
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
- (BOOL)readAlarmTriggerMode {
    __block BOOL success = NO;
    [MKWBInterface wb_readAlarmTriggerMode:self.alarmType sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.alarmTriggerMode = [returnData[@"result"][@"mode"] integerValue];
        
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configAlarmTriggerMode {
    __block BOOL success = NO;
    [MKWBInterface wb_configAlarmTriggerMode:self.alarmTriggerMode alarmType:self.alarmType sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readExitAlarmTime {
    __block BOOL success = NO;
    [MKWBInterface wb_readAlarmExitTime:self.alarmType sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.exitAlarmTime = returnData[@"result"][@"time"];
        
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configExitAlarmTime {
    __block BOOL success = NO;
    [MKWBInterface wb_configAlarmExitTime:[self.exitAlarmTime integerValue] alarmType:self.alarmType sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readStrategy {
    __block BOOL success = NO;
    [MKWBInterface wb_readAlarmPositioningStrategy:self.alarmType sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.alarmStrategy = [returnData[@"result"][@"strategy"] integerValue];
        
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configStrategy {
    __block BOOL success = NO;
    [MKWBInterface wb_configAlarmPositioningStrategy:self.alarmStrategy alarmType:self.alarmType sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readLogic {
    __block BOOL success = NO;
    [MKWBInterface wb_readAlarmReportingDataLogicWithType:self.alarmType sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.logic = [returnData[@"result"][@"logic"] integerValue];
        
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configLogic {
    __block BOOL success = NO;
    [MKWBInterface wb_configAlarmReportingDataLogic:self.logic alarmType:self.alarmType sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readNotifyAlarmStart {
    __block BOOL success = NO;
    [MKWBInterface wb_readAlarmEventStart:self.alarmType sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.alarmStart = [returnData[@"result"][@"isOn"] boolValue];
        
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configNotifyAlarmStart {
    __block BOOL success = NO;
    [MKWBInterface wb_configAlarmEventStart:self.alarmStart alarmType:self.alarmType sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readNotifyAlarmEnd {
    __block BOOL success = NO;
    [MKWBInterface wb_readAlarmEventEnd:self.alarmType sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.alarmEnd = [returnData[@"result"][@"isOn"] boolValue];
        
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configNotifyAlarmEnd {
    __block BOOL success = NO;
    [MKWBInterface wb_configAlarmEventEnd:self.alarmEnd alarmType:self.alarmType sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readContinuousReportInterval {
    __block BOOL success = NO;
    [MKWBInterface wb_readAlarmReportInterval:self.alarmType sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.continuousInterval = returnData[@"result"][@"interval"];
        
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configContinuousReportInterval {
    __block BOOL success = NO;
    [MKWBInterface wb_configAlarmReportInterval:[self.continuousInterval integerValue] alarmType:self.alarmType sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readEXitByReportMaxCount {
    __block BOOL success = NO;
    [MKWBInterface wb_readAlarmExitByReportMaxCountWithType:self.alarmType sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.exitByReportCount = returnData[@"result"][@"count"];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configEXitByReportMaxCount {
    __block BOOL success = NO;
    [MKWBInterface wb_configAlarmExitByReportMaxCount:[self.exitByReportCount integerValue] alarmType:self.alarmType sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readExitByReportMaxInterval {
    __block BOOL success = NO;
    [MKWBInterface wb_readAlarmExitByReportIntervalWithType:self.alarmType sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.exitByReportInterval = returnData[@"result"][@"interval"];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configExitByReportMaxInterval {
    __block BOOL success = NO;
    [MKWBInterface wb_configAlarmExitByReportInterval:[self.exitByReportInterval integerValue] alarmType:self.alarmType sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readExitByAlarmDuration {
    __block BOOL success = NO;
    [MKWBInterface wb_readAlarmExitByAlarmMaxDurationWithType:self.alarmType sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.exitByAlarmDuration = returnData[@"result"][@"duration"];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configExitByAlarmDuration {
    __block BOOL success = NO;
    [MKWBInterface wb_configAlarmExitByAlarmMaxDuration:[self.exitByAlarmDuration integerValue] alarmType:self.alarmType sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readExitByAlarmReportInterval {
    __block BOOL success = NO;
    [MKWBInterface wb_readAlarmExitByAlarmReportIntervalWithType:self.alarmType sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.exitByAlarmReportInterval = returnData[@"result"][@"interval"];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configExitByAlarmReportInterval {
    __block BOOL success = NO;
    [MKWBInterface wb_configAlarmExitByAlarmReportInterval:[self.exitByAlarmReportInterval integerValue] alarmType:self.alarmType sucBlock:^{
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
    if (!ValidStr(self.exitAlarmTime) || [self.exitAlarmTime integerValue] < 5 || [self.exitAlarmTime integerValue] > 15) {
        return NO;
    }
    if (!ValidStr(self.continuousInterval) || [self.continuousInterval integerValue] < 1 || [self.continuousInterval integerValue] > 1440) {
        return NO;
    }
    if (!ValidStr(self.exitByReportCount) || [self.exitByReportCount integerValue] < 1 || [self.exitByReportCount integerValue] > 255) {
        return NO;
    }
    if (!ValidStr(self.exitByReportInterval) || [self.exitByReportInterval integerValue] < 10 || [self.exitByReportInterval integerValue] > 600) {
        return NO;
    }
    if (!ValidStr(self.exitByAlarmDuration) || [self.exitByAlarmDuration integerValue] < 10 || [self.exitByAlarmDuration integerValue] > 65535) {
        return NO;
    }
    if (!ValidStr(self.exitByAlarmReportInterval) || [self.exitByAlarmReportInterval integerValue] < 10 || [self.exitByAlarmReportInterval integerValue] > 600) {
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
