#pragma mark ****************************************Enumerate************************************************

#pragma mark - MKWBCentralManager

typedef NS_ENUM(NSInteger, mk_wb_centralConnectStatus) {
    mk_wb_centralConnectStatusUnknow,                                           //未知状态
    mk_wb_centralConnectStatusConnecting,                                       //正在连接
    mk_wb_centralConnectStatusConnected,                                        //连接成功
    mk_wb_centralConnectStatusConnectedFailed,                                  //连接失败
    mk_wb_centralConnectStatusDisconnect,
};

typedef NS_ENUM(NSInteger, mk_wb_centralManagerStatus) {
    mk_wb_centralManagerStatusUnable,                           //不可用
    mk_wb_centralManagerStatusEnable,                           //可用状态
};

typedef NS_ENUM(NSInteger, mk_wb_deviceMode) {
    mk_wb_deviceMode_standbyMode,         //Standby mode
    mk_wb_deviceMode_periodicMode,        //Periodic mode
    mk_wb_deviceMode_timingMode,          //Timing mode
    mk_wb_deviceMode_motionMode,          //Motion Mode
    mk_wb_deviceMode_timeSegmentedMode,   //Time-Segmented Mode
};

typedef NS_ENUM(NSInteger, mk_wb_lowPowerPrompt) {
    mk_wb_lowPowerPrompt_tenPercent,
    mk_wb_lowPowerPrompt_twentyPercent,
    mk_wb_lowPowerPrompt_thirtyPercent,
    mk_wb_lowPowerPrompt_fortyPercent,
    mk_wb_lowPowerPrompt_fiftyPercent,
    mk_wb_lowPowerPrompt_sixtyPercent,
};

typedef NS_ENUM(NSInteger, mk_wb_vibrationIntensityType) {
    mk_wb_vibrationIntensityType_no,
    mk_wb_vibrationIntensityType_low,
    mk_wb_vibrationIntensityType_medium,
    mk_wb_vibrationIntensityType_high
};

typedef NS_ENUM(NSInteger, mk_wb_nanoBeaconAdvType) {
    mk_wb_nanoBeaconAdvType_all,
    mk_wb_nanoBeaconAdvType_norma,
    mk_wb_nanoBeaconAdvType_trigger,
};

typedef NS_ENUM(NSInteger, mk_wb_nanoBeaconTriggerStatus) {
    mk_wb_nanoBeaconTriggerStatus_all,
    mk_wb_nanoBeaconTriggerStatus_no,
    mk_wb_nanoBeaconTriggerStatus_cutOff,
    mk_wb_nanoBeaconTriggerStatus_button,
    mk_wb_nanoBeaconTriggerStatus_btnAndCutOff
};

typedef NS_ENUM(NSInteger, mk_wb_positioningStrategy) {
    mk_wb_positioningStrategy_ble,      //BLE
    mk_wb_positioningStrategy_gps,      //GPS
    mk_wb_positioningStrategy_bleAndGps_1,  //BLE + GPS
    mk_wb_positioningStrategy_bleAndGps_2,  //BLE * GPS
    mk_wb_positioningStrategy_bleAndGps_3,  //BLE & GPS
};

typedef NS_ENUM(NSInteger, mk_wb_alarmType) {
    mk_wb_alarmType_alarm1,
    mk_wb_alarmType_alarm2
};

typedef NS_ENUM(NSInteger, mk_wb_alarmReportingDataLogic) {
    mk_wb_alarmReportingDataLogic_continuousAlarm,
    mk_wb_alarmReportingDataLogic_exitByReportCount,
    mk_wb_alarmReportingDataLogic_exitByAlarmDuration
};

typedef NS_ENUM(NSInteger, mk_wb_alarmTriggerType) {
    mk_wb_alarmTriggerType_singleClick,
    mk_wb_alarmTriggerType_doubleClicks,
    mk_wb_alarmTriggerType_tripleClicks,
    mk_wb_alarmTriggerType_fourClicks,
    mk_wb_alarmTriggerType_fiveClicks,
    mk_wb_alarmTriggerType_sixClicks,
    mk_wb_alarmTriggerType_sevenClicks,
    mk_wb_alarmTriggerType_eightClicks,
    mk_wb_alarmTriggerType_nineClicks,
    mk_wb_alarmTriggerType_tenClicks,
    mk_wb_alarmTriggerType_longPress1s,
    mk_wb_alarmTriggerType_longPress2s,
    mk_wb_alarmTriggerType_longPress3s,
    mk_wb_alarmTriggerType_longPress4s,
    mk_wb_alarmTriggerType_longPress5s,
    mk_wb_alarmTriggerType_longPress6s,
    mk_wb_alarmTriggerType_longPress7s,
    mk_wb_alarmTriggerType_longPress8s,
    mk_wb_alarmTriggerType_longPress9s,
    mk_wb_alarmTriggerType_longPress10s
};

typedef NS_ENUM(NSInteger, mk_wb_alertAlarmTriggerMode) {
    mk_wb_alertAlarmTriggerMode_doubleClick,
    mk_wb_alertAlarmTriggerMode_tripleClick,
    mk_wb_alertAlarmTriggerMode_longPressOneSecond,
    mk_wb_alertAlarmTriggerMode_longPressTwoSeconds,
    mk_wb_alertAlarmTriggerMode_longPressThreeSeconds
};

typedef NS_ENUM(NSInteger, mk_wb_filterRelationship) {
    mk_wb_filterRelationship_null,
    mk_wb_filterRelationship_mac,
    mk_wb_filterRelationship_advName,
    mk_wb_filterRelationship_rawData,
    mk_wb_filterRelationship_advNameAndRawData,
    mk_wb_filterRelationship_macAndadvNameAndRawData,
    mk_wb_filterRelationship_advNameOrRawData,
};

typedef NS_ENUM(NSInteger, mk_wb_filterByTLMVersion) {
    mk_wb_filterByTLMVersion_null,             //Do not filter data.
    mk_wb_filterByTLMVersion_0,                //Unencrypted TLM data.
    mk_wb_filterByTLMVersion_1,                //Encrypted TLM data.
};

typedef NS_ENUM(NSInteger, mk_wb_filterByOther) {
    mk_wb_filterByOther_A,                 //Filter by A condition.
    mk_wb_filterByOther_AB,                //Filter by A & B condition.
    mk_wb_filterByOther_AOrB,              //Filter by A | B condition.
    mk_wb_filterByOther_ABC,               //Filter by A & B & C condition.
    mk_wb_filterByOther_ABOrC,             //Filter by (A & B) | C condition.
    mk_wb_filterByOther_AOrBOrC,           //Filter by A | B | C condition.
};

typedef NS_ENUM(NSInteger, mk_wb_dataFormat) {
    mk_wb_dataFormat_DAS,
    mk_wb_dataFormat_Customer,
};

typedef NS_ENUM(NSInteger, mk_wb_positioningSystem) {
    mk_wb_positioningSystem_GPS,
    mk_wb_positioningSystem_Beidou,
    mk_wb_positioningSystem_GPSAndBeidou
};

typedef NS_ENUM(NSInteger, mk_wb_loraWanRegion) {
    mk_wb_loraWanRegionAS923,
    mk_wb_loraWanRegionAU915,
    mk_wb_loraWanRegionEU868,
    mk_wb_loraWanRegionKR920,
    mk_wb_loraWanRegionIN865,
    mk_wb_loraWanRegionUS915,
    mk_wb_loraWanRegionRU864,
    mk_wb_loraWanRegionAS923_1,
    mk_wb_loraWanRegionAS923_2,
    mk_wb_loraWanRegionAS923_3,
    mk_wb_loraWanRegionAS923_4,
};

typedef NS_ENUM(NSInteger, mk_wb_loraWanModem) {
    mk_wb_loraWanModemABP,
    mk_wb_loraWanModemOTAA,
};

typedef NS_ENUM(NSInteger, mk_wb_loraWanMessageType) {
    mk_wb_loraWanUnconfirmMessage,          //Non-acknowledgement frame.
    mk_wb_loraWanConfirmMessage,            //Confirm the frame.
};

typedef NS_ENUM(NSInteger, mk_wb_txPower) {
    mk_wb_txPowerNeg40dBm,   //RadioTxPower:-40dBm
    mk_wb_txPowerNeg20dBm,   //-20dBm
    mk_wb_txPowerNeg16dBm,   //-16dBm
    mk_wb_txPowerNeg12dBm,   //-12dBm
    mk_wb_txPowerNeg8dBm,    //-8dBm
    mk_wb_txPowerNeg4dBm,    //-4dBm
    mk_wb_txPower0dBm,       //0dBm
    mk_wb_txPower3dBm,       //3dBm
    mk_wb_txPower4dBm,       //4dBm
};

typedef NS_ENUM(NSInteger, mk_wb_bluetoothFixMechanism) {
    mk_wb_bluetoothFixMechanism_timePriority,
    mk_wb_bluetoothFixMechanism_rssiPriority,
};

typedef NS_ENUM(NSInteger, mk_wb_detectionStatus) {
    mk_wb_detectionStatus_noMotionDetected,
    mk_wb_detectionStatus_motionDetected,
    mk_wb_detectionStatus_all
};

typedef NS_ENUM(NSInteger, mk_wb_sensorSensitivity) {
    mk_wb_sensorSensitivity_low,
    mk_wb_sensorSensitivity_medium,
    mk_wb_sensorSensitivity_high,
    mk_wb_sensorSensitivity_all
};

typedef NS_ENUM(NSInteger, mk_wb_doorStatus) {
    mk_wb_doorStatus_close,
    mk_wb_doorStatus_open,
    mk_wb_doorStatus_all
};

typedef NS_ENUM(NSInteger, mk_wb_delayResponseStatus) {
    mk_wb_delayResponseStatus_low,
    mk_wb_delayResponseStatus_medium,
    mk_wb_delayResponseStatus_high,
    mk_wb_delayResponseStatus_all
};

@protocol mk_wb_indicatorSettingsProtocol <NSObject>

/// V1.0.7
@property (nonatomic, assign)BOOL supportDeviceState;

@property (nonatomic, assign)BOOL LowPower;
@property (nonatomic, assign)BOOL Charging;
@property (nonatomic, assign)BOOL FullCharge;
@property (nonatomic, assign)BOOL Broadcast;
@property (nonatomic, assign)BOOL NetworkCheck;
@property (nonatomic, assign)BOOL InFix;
@property (nonatomic, assign)BOOL FixSuccessful;
@property (nonatomic, assign)BOOL FailToFix;
@property (nonatomic, assign)BOOL DeviceState;

@end

@protocol mk_wb_timingModeReportingTimePointProtocol <NSObject>

/// 0~23
@property (nonatomic, assign)NSInteger hour;

/// 0:00   1:15   2:30   3:45
@property (nonatomic, assign)NSInteger minuteGear;

@end

@protocol mk_wb_timeSegmentedModeTimePeriodSettingProtocol <NSObject>

/// 0~24
@property (nonatomic, assign)NSInteger startHour;

/// 0-59
@property (nonatomic, assign)NSInteger startMinuteGear;

/// 0~24
@property (nonatomic, assign)NSInteger endHour;

/// 0-59
@property (nonatomic, assign)NSInteger endMinuteGear;

/// Report Interval   30s - 86400s
@property (nonatomic, assign)NSInteger interval;

@end

@protocol mk_wb_BLEFilterRawDataProtocol <NSObject>

/// The currently filtered data type, refer to the definition of different Bluetooth data types by the International Bluetooth Organization, 1 byte of hexadecimal data
@property (nonatomic, copy)NSString *dataType;

/// Data location to start filtering.
@property (nonatomic, assign)NSInteger minIndex;

/// Data location to end filtering.
@property (nonatomic, assign)NSInteger maxIndex;

/// The currently filtered content. If minIndex==0,maxIndex must be 0.The data length should be maxIndex-minIndex, if maxIndex=0&&minIndex==0, the item length is not checked whether it meets the requirements.MAX length:29 Bytes
@property (nonatomic, copy)NSString *rawData;

@end

#pragma mark ****************************************Delegate************************************************

@protocol mk_wb_centralManagerScanDelegate <NSObject>

/// Scan to new device.
/// @param deviceModel device
/*
 @{
 @"rssi":@(-55),
 @"peripheral":peripheral,
 @"deviceName":@"LW008-MT",
 
 @"deviceType":@"00",           //@"00"
 @"txPower":@(-55),             //dBm
 @"workMode":@"0",           //0 (Standby Mode), 1 (Timing Mode), 2 (Periodic Mode), 3 (Motion Mode) 4(Self-test failed)
 @"needPassword":@(YES),
 @"lightOverThreshold":@(NO),               //Whether the light is over threshold.
 @"highTemperatureOverThreshold":@(YES),               //Whether over the temperature limits threshold.
 @"lowTemperatureBelowThreshold":@(YES),               //Whether below the temperature limits threshold.
 @"alarm":@(NO),        //Whether alarm,
 @"manDown":@(YES),
 @"vibrate":@(NO),
 @"downLink":@(YES),
 @"voltage":@"3.333",           //V
 @"macAddress":@"AA:BB:CC:DD:EE:FF",
 @"connectable":advDic[CBAdvertisementDataIsConnectable],
 }
 */
- (void)mk_wb_receiveDevice:(NSDictionary *)deviceModel;

@optional

/// Starts scanning equipment.
- (void)mk_wb_startScan;

/// Stops scanning equipment.
- (void)mk_wb_stopScan;

@end


@protocol mk_wb_centralManagerLogDelegate <NSObject>

- (void)mk_wb_receiveLog:(NSString *)deviceLog;

@end
