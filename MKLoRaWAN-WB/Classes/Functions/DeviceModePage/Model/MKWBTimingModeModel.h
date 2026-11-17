//
//  MKWBTimingModeModel.h
//  MKLoRaWAN-WB_Example
//
//  Created by aa on 2021/5/24.
//  Copyright © 2021 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "MKWBSDKNormalDefines.h"
#import "MKLoRaTimingModePageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKWBTimingModeTimePointModel : NSObject<mk_wb_timingModeReportingTimePointProtocol>

/// 0~23
@property (nonatomic, assign)NSInteger hour;

/// 0-59
@property (nonatomic, assign)NSInteger minuteGear;

@end

@interface MKWBTimingModeModel : NSObject<MKLoRaTimingModePageProtocol>

/*
 0:BLE
 1:GPS
 2:BLE+GPS
 3:BLE*GPS
 */
@property (nonatomic, assign)NSInteger strategy;

@property (nonatomic, strong)NSArray <MKWBTimingModeTimePointModel *>*pointList;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configData:(NSArray <MKWBTimingModeTimePointModel *>*)pointList
          sucBlock:(void (^)(void))sucBlock
       failedBlock:(void (^)(NSError *error))failedBlock;



@property (nonatomic, assign)NSInteger maxPointList;

@end

NS_ASSUME_NONNULL_END
