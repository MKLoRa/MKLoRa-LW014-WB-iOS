//
//  MKWBPeriodicModeModel.h
//  MKLoRaWAN-WB_Example
//
//  Created by aa on 2021/5/24.
//  Copyright © 2021 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "MKLoRaPeriodicModePageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKWBPeriodicModeModel : NSObject<MKLoRaPeriodicModePageProtocol>

@property (nonatomic, assign)NSInteger strategy;
@property (nonatomic, copy)NSString *interval;

@end

NS_ASSUME_NONNULL_END
