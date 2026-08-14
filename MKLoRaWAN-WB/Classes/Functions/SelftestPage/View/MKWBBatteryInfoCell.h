//
//  MKWBBatteryInfoCell.h
//  MKLoRaWAN-WB_Example
//
//  Created by aa on 2025/1/14.
//  Copyright © 2025 lovexiaoxia. All rights reserved.
//

#import <MKBaseModuleLibrary/MKBaseCell.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKWBBatteryInfoCellModel : NSObject

@property (nonatomic, copy)NSString *msg;

@property (nonatomic, copy)NSString *workTimes;

@property (nonatomic, copy)NSString *advCount;

@property (nonatomic, copy)NSString *blePostionTimes;

@property (nonatomic, copy)NSString *gpsPostionTimes;

@property (nonatomic, copy)NSString *axisWakeupTimes;

@property (nonatomic, copy)NSString *motorVibrationTimes;

@property (nonatomic, copy)NSString *redLightTimes;

@property (nonatomic, copy)NSString *greenLightTimes;

@property (nonatomic, copy)NSString *blueLightTimes;

@property (nonatomic, copy)NSString *loraSendCount;

@property (nonatomic, copy)NSString *loraPowerConsumption;

@property (nonatomic, copy)NSString *batteryPower;

// ========== 新增四个属性 ==========
@property (nonatomic, copy)NSString *alarm1TotalTime;       // ALARM1累计触发时长
@property (nonatomic, copy)NSString *alarm2TotalTime;       // ALARM2累计触发时长
@property (nonatomic, copy)NSString *motionStationaryTimes; // 运动模式静止定位次数
@property (nonatomic, copy)NSString *motionMovedTimes;      // 运动模式运动定位次数

@end

@interface MKWBBatteryInfoCell : MKBaseCell

@property (nonatomic, strong)MKWBBatteryInfoCellModel *dataModel;

+ (MKWBBatteryInfoCell *)initCellWithTableView:(UITableView *)tableView;

@end

NS_ASSUME_NONNULL_END
