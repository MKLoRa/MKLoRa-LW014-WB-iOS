//
//  MKWBSelftestModel.h
//  MKLoRaWAN-WB_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKWBSelftestModel : NSObject

@property (nonatomic, copy)NSString *gps;

@property (nonatomic, copy)NSString *acceData;

@property (nonatomic, copy)NSString *pcbaStatus;

@property (nonatomic, strong)NSDictionary *allInfo;

@property (nonatomic, assign)NSInteger motorState;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;;

@end

NS_ASSUME_NONNULL_END
