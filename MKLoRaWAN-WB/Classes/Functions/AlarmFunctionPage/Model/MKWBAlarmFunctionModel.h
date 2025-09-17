//
//  MKWBAlarmFunctionModel.h
//  MKLoRaWAN-WB_Example
//
//  Created by aa on 2023/7/1.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKWBAlarmFunctionModel : NSObject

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
@property (nonatomic, assign)NSInteger alarm1TriggerMode;

@property (nonatomic, copy)NSString *exitAlarm1Time;

/*
 0:BLE
 1:GPS
 2:BLE+GPS
 3:BLE*GPS
 */
@property (nonatomic, assign)NSInteger alarm1Strategy;

@property (nonatomic, copy)NSString *alarm1ReportInterval;

@property (nonatomic, assign)BOOL alarm1Start;

@property (nonatomic, assign)BOOL alarm1End;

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
@property (nonatomic, assign)NSInteger alarm2TriggerMode;

@property (nonatomic, copy)NSString *exitAlarm2Time;

/*
 0:BLE
 1:GPS
 2:BLE+GPS
 3:BLE*GPS
 */
@property (nonatomic, assign)NSInteger alarm2Strategy;

@property (nonatomic, copy)NSString *alarm2ReportInterval;

@property (nonatomic, assign)BOOL alarm2Start;

@property (nonatomic, assign)BOOL alarm2End;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END
