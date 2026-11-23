//
//  MKWBDebuggerModel.m
//  MKLoRaWAN-WB_Example
//
//  Created by aa on 2023/7/5.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import "MKWBDebuggerModel.h"

#import "MKWBCentralManager.h"
#import "MKLoRaLogDatabaseManager.h"

@interface MKWBDebuggerModel ()<mk_wb_centralManagerLogDelegate>

@property (nonatomic, copy)void (^logBlock)(NSString *log);

@end

@implementation MKWBDebuggerModel

#pragma mark - MKLoRaDebuggerPageProtocol
- (void)fetchLogDataWithSucBlock:(void (^)(NSArray<NSDictionary *> * _Nonnull))sucBlock
                     failedBlock:(void (^)(NSError * _Nonnull))failedBlock {
    [MKLoRaLogDatabaseManager readLocalLogsWithMacAddress:self.macAddress
                                               databaseName:@"MKWBLogDB"
                                               tableName:@"MKWBLogDataTable"
                                               sucBlock:sucBlock
                                            failedBlock:failedBlock];
}

- (void)deleteAllLogsWithSucBlock:(void (^)(void))sucBlock
                      failedBlock:(void (^)(NSError * _Nonnull))failedBlock {
    [MKLoRaLogDatabaseManager deleteDatasWithMacAddress:self.macAddress
                                             databaseName:@"MKWBLogDB"
                                             tableName:@"MKWBLogDataTable"
                                             sucBlock:sucBlock
                                          failedBlock:failedBlock];
}

- (void)insertLogDatas:(NSArray<NSDictionary *> *)logList
            macAddress:(NSString *)macAddress
             sucBlock:(void (^)(void))sucBlock
          failedBlock:(void (^)(NSError * _Nonnull))failedBlock {
    [MKLoRaLogDatabaseManager insertLogDatas:logList
                                macAddress:macAddress
                                  databaseName:@"MKWBLogDB"
                                  tableName:@"MKWBLogDataTable"
                                  sucBlock:sucBlock
                               failedBlock:failedBlock];
}

- (void)startDebuggerModeWithLogBlock:(void (^)(NSString * _Nonnull))logBlock {
    self.logBlock = logBlock;
    [MKWBCentralManager shared].logDelegate = self;
    [[MKWBCentralManager shared] notifyLogData:YES];
}

- (void)stopDebuggerMode {
    self.logBlock = nil;
    [[MKWBCentralManager shared] notifyLogData:NO];
}

#pragma mark - mk_wb_centralManagerLogDelegate
- (void)mk_wb_receiveLog:(NSString *)deviceLog {
    if (!self.logBlock || deviceLog.length == 0) {
        return;
    }
    self.logBlock(deviceLog);
}

#pragma mark - getter
- (BOOL)isDeviceConnected {
    return ([MKWBCentralManager shared].connectStatus == mk_wb_centralConnectStatusConnected);
}


#pragma mark - MKLoRaDebuggerPageProtocol optional
- (NSString *)debuggerModeStartNotificationName {
    return @"mk_wb_startDebuggerMode";
}

- (NSString *)debuggerModeStopNotificationName {
    return @"mk_wb_stopDebuggerMode";
}

- (NSString *)popToRootViewControllerNotificationName {
    return @"mk_wb_popToRootViewControllerNotification";
}

- (NSString *)peripheralConnectStateChangedNotificationName {
    return mk_wb_peripheralConnectStateChangedNotification;
}

@end
