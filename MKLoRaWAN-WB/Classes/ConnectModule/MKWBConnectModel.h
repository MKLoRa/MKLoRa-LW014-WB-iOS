//
//  MKWBConnectModel.h
//  MKLoRaWAN-WB_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@class CBPeripheral;
@interface MKWBConnectModel : NSObject

+ (MKWBConnectModel *)shared;

/// 设备连接的时候是否需要密码
@property (nonatomic, assign, readonly)BOOL hasPassword;

/// 设备类型,   @"00":LR1110    @"10":L76
@property (nonatomic, copy, readonly)NSString *deviceType;

/// V1.0.7之后支持Alarm Type Settings新协议
/*
 1.General>Alarm Function 下页面整体修改
 2.Device>Indicator Settings 页面下新增“Device State”指示灯开关
 3.Positioning 页面下新增参数“GNSS Statellite Data Report When Fix Sucessful”
 4.Positioing>GPS Fix页面下参数“PDOP”的范围改为“5~100”，单位仍为0.1，参数“Extra Positioning Duration ”的范围修改为“0~600”
 5.General>Device Mode>Periodic Mode页面下参数“Report Interval”的范围修改为“30~86400s”
 */
@property (nonatomic, assign, readonly)BOOL isV107;

/// 连接设备
/// @param peripheral 设备
/// @param password 密码
/// @param deviceType 00:LR1110    10:L76
/// @param sucBlock 成功回调
/// @param failedBlock 失败回调
- (void)connectDevice:(CBPeripheral *)peripheral
             password:(NSString *)password
           deviceType:(NSString *)deviceType
             sucBlock:(void (^)(void))sucBlock
          failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END
