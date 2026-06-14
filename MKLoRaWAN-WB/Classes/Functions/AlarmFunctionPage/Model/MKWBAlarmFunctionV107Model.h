//
//  MKWBAlarmFunctionV107Model.h
//  MKLoRaWAN-WB_Example
//
//  Created by aa on 2026/6/13.
//  Copyright © 2026 lovexiaoxia. All rights reserved.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKWBAlarmFunctionV107Model : NSObject

/*
 0：连按1次
 1：连按2次
 2：连按3次
 3：连按4次
 4：连按5次
 5：连按6次
 6：连按7次
 7：连按8次
 8：连按9次
 9：连按10次
 10：长按1秒
 11：长按2秒
 12：长按3秒
 13：长按4秒
 14：长按5秒
 15：长按6秒
 16：长按7秒
 17：长按8秒
 18：长按9秒
 19：长按10秒
 */
@property (nonatomic, assign)NSInteger alarmTriggerMode;

@property (nonatomic, copy)NSString *exitAlarmTime;

/*
 0:BLE
 1:GPS
 2:BLE+GPS
 3:BLE*GPS
 */
@property (nonatomic, assign)NSInteger alarmStrategy;

/// 0:Continuous alarm 1:Exit by report count 2:Exit by alarm duration
@property (nonatomic, assign)NSInteger logic;

@property (nonatomic, copy)NSString *alarmReportInterval;

@property (nonatomic, assign)BOOL alarmStart;

@property (nonatomic, assign)BOOL alarmEnd;

@property (nonatomic, copy)NSString *continuousInterval;

@property (nonatomic, copy)NSString *exitByReportCount;

@property (nonatomic, copy)NSString *exitByReportInterval;

@property (nonatomic, copy)NSString *exitByAlarmDuration;

@property (nonatomic, copy)NSString *exitByAlarmReportInterval;

- (instancetype)initWithAlarmType:(NSInteger)alarmType;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END
