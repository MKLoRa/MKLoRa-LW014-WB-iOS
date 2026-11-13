//
//  MKWBBleFixDataModel.h
//  MKLoRaWAN-WB_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "MKWBFilterBleFixProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKWBBleFixDataModel : NSObject<MKWBFilterBleFixProtocol>

/// 导航栏标题
@property (nonatomic, copy) NSString *pageTitle;

/// 保存按钮图标名（不带 .png）
@property (nonatomic, copy) NSString *saveIconName;

/// 1~10
@property (nonatomic, copy)NSString *timeout;

/// 1~25
@property (nonatomic, copy)NSString *number;

/// @"0":Time Priority, @"1":Rssi Priority.
@property (nonatomic, assign)NSInteger priority;

/// WB 没有 PHY 接口，保留属性以满足 Protocol，值固定为 0
@property (nonatomic, assign)NSInteger phy;

/// -127~0
@property (nonatomic, assign)NSInteger rssi;

/// @[@"Null",@"Only MAC",@"Only ADV Name",@"Only Raw Data",@"ADV Name & Raw Data",@"MAC & ADV Name & Raw Data",@"ADV Name | Raw Data"]
@property (nonatomic, assign)NSInteger relationship;

@end

NS_ASSUME_NONNULL_END
