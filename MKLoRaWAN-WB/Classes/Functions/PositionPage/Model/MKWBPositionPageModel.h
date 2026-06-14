//
//  MKWBPositionPageModel.h
//  MKLoRaWAN-WB_Example
//
//  Created by aa on 2024/12/7.
//  Copyright © 2024 lovexiaoxia. All rights reserved.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKWBPositionPageModel : NSObject

@property (nonatomic, assign)BOOL gpsExtremeMode;

@property (nonatomic, assign)BOOL bleFix;

@property (nonatomic, assign)BOOL bleFailure;

/// V1.0.7
@property (nonatomic, assign)BOOL GNSS;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configGpsLimitUploadStatus:(BOOL)isOn
                          sucBlock:(void (^)(void))sucBlock
                       failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configBeaconVoltageStatus:(BOOL)isOn
                         sucBlock:(void (^)(void))sucBlock
                      failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configBeaconFailureStatus:(BOOL)isOn
                         sucBlock:(void (^)(void))sucBlock
                      failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configGPSGNSSStatelliteDataReportStatus:(BOOL)isOn
                                       sucBlock:(void (^)(void))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END
