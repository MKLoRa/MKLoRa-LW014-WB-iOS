
typedef NS_ENUM(NSInteger, mk_wb_taskOperationID) {
    mk_wb_defaultTaskOperationID,
    
#pragma mark - Read
    mk_wb_taskReadDeviceModelOperation,        //读取产品型号
    mk_wb_taskReadFirmwareOperation,           //读取固件版本
    mk_wb_taskReadHardwareOperation,           //读取硬件类型
    mk_wb_taskReadSoftwareOperation,           //读取软件版本
    mk_wb_taskReadManufacturerOperation,       //读取厂商信息
    mk_wb_taskReadDeviceTypeOperation,         //读取产品类型
    
#pragma mark - 系统参数读取
    mk_wb_taskReadMacAddressOperation,              //读取mac地址
    mk_wb_taskReadMotorStateOperation,          //读取马达异常状态
    mk_wb_taskReadTimeZoneOperation,            //读取时区
    mk_wb_taskReadHeartbeatIntervalOperation,   //读取设备心跳间隔
    mk_wb_taskReadIndicatorSettingsOperation,   //读取指示灯开关状态
    mk_wb_taskReadHallPowerOffStatusOperation,      //读取霍尔关机功能
    mk_wb_taskReadShutdownPayloadStatusOperation,   //读取关机信息上报状态
    mk_wb_taskReadThreeAxisWakeupConditionsOperation,       //读取三轴唤醒条件
    mk_wb_taskReadThreeAxisMotionParametersOperation,       //读取运动检测判断条件
    mk_wb_taskReadVibrationIntensityOperation,              //读取马达震动强度
    mk_wb_taskReadBatteryVoltageOperation,          //读取电池电量
    mk_wb_taskReadPCBAStatusOperation,              //读取产测状态
    mk_wb_taskReadSelftestStatusOperation,          //读取自检故障原因
    mk_wb_taskReadTemperatureOperation,                     //读取温度
    mk_wb_taskReadLightIlluminationIntensityOperation,      //读取光照
    
#pragma mark - 电池管理参数
    mk_wb_taskReadAllCycleBatteryInformationOperation,  //读取所有周期电池电量消耗
    mk_wb_taskReadLowPowerPromptOperation,          //读取低电百分比
    mk_wb_taskReadLowPowerPayloadStatusOperation,   //读取低电触发心跳开关状态
    mk_wb_taskReadLowPowerPayloadIntervalOperation,     //读取低电状态下低电信息包上报间隔
    mk_wb_taskReadAutoPowerOnAfterChargingOperation,    //读取充电自动开机功能
    
#pragma mark - 蓝牙参数读取
    mk_wb_taskReadConnectationNeedPasswordOperation,    //读取连接是否需要密码
    mk_wb_taskReadPasswordOperation,                    //读取连接密码
    mk_wb_taskReadBroadcastTimeoutOperation,            //读取蓝牙广播超时时间
    mk_wb_taskReadBeaconStatusOperation,                //读取Beacon模式开关
    mk_wb_taskReadAdvIntervalOperation,                 //读取广播间隔
    mk_wb_taskReadTxPowerOperation,                     //读取蓝牙TX Power
    mk_wb_taskReadDeviceNameOperation,                  //读取广播名称
    
#pragma mark - 模式相关参数读取
    mk_wb_taskReadWorkModeOperation,            //读取工作模式
    mk_wb_taskReadStandbyModePositioningStrategyOperation,          //读取待机模式定位策略
    mk_wb_taskReadPeriodicModePositioningStrategyOperation,         //读取定期模式定位策略
    mk_wb_taskReadPeriodicModeReportIntervalOperation,              //读取定期模式上报间隔
    mk_wb_taskReadTimingModePositioningStrategyOperation,           //读取定时模式定位策略
    mk_wb_taskReadTimingModeReportingTimePointOperation,            //读取定时模式时间点
    mk_wb_taskReadMotionModeEventsNotifyEventOnStartOperation,      //读取运动模式-运动开始事件信息开关
    mk_wb_taskReadMotionModeEventsFixOnStartOperation,              //读取运动模式-运动开始定位开关
    mk_wb_taskReadMotionModePosStrategyOnStartOperation,            //读取运动开始定位策略
    mk_wb_taskReadMotionModeNumberOfFixOnStartOperation,            //读取运动开始定位上报次数
    mk_wb_taskReadMotionModeEventsNotifyEventInTripOperation,       //读取运动模式-运动中事件信息开关
    mk_wb_taskReadMotionModeEventsFixInTripOperation,               //读取运动模式-运动中定位开关
    mk_wb_taskReadMotionModePosStrategyInTripOperation,             //读取运动中定位策略
    mk_wb_taskReadMotionModeReportIntervalInTripOperation,          //读取运动中定位间隔
    mk_wb_taskReadMotionModeEventsNotifyEventOnEndOperation,      //读取运动模式-运动结束事件信息开关
    mk_wb_taskReadMotionModeEventsFixOnEndOperation,              //读取运动模式-运动结束定位开关
    mk_wb_taskReadMotionModePosStrategyOnEndOperation,              //读取运动结束定位策略
    mk_wb_taskReadMotionModeReportIntervalOnEndOperation,           //读取运动结束定位间隔
    mk_wb_taskReadMotionModeNumberOfFixOnEndOperation,              //读取运动结束定位次数
    mk_wb_taskReadMotionModeTripEndTimeoutOperation,                //读取运动结束判断时间
    mk_wb_taskReadMotionModeEventsFixOnStationaryStateOperation,    //读取运动模式-静止定位开关
    mk_wb_taskReadPosStrategyOnStationaryOperation,                 //读取运动静止状态定位策略
    mk_wb_taskReadReportIntervalOnStationaryOperation,              //读取运动禁止状态上报间隔
    mk_wb_taskReadTimeSegmentedModeStrategyOperation,               //读取定时+定期模式-定位策略
    mk_wb_taskReadTimeSegmentedModeTimePeriodSettingOperation,      //读取定时+定期模式-定时时间段
    
#pragma mark - 蓝牙扫描过滤参数读取
    mk_wb_taskReadRssiFilterValueOperation,             //读取RSSI过滤规则
    mk_wb_taskReadFilterRelationshipOperation,          //读取广播内容过滤逻辑
    mk_wb_taskReadFilterTypeStatusOperation,            //读取过滤设备类型开关
    mk_wb_taskReadFilterByMacPreciseMatchOperation, //读取精准过滤MAC开关
    mk_wb_taskReadFilterByMacReverseFilterOperation,    //读取反向过滤MAC开关
    mk_wb_taskReadFilterMACAddressListOperation,        //读取MAC过滤列表
    mk_wb_taskReadFilterByAdvNamePreciseMatchOperation, //读取精准过滤ADV Name开关
    mk_wb_taskReadFilterByAdvNameReverseFilterOperation,    //读取反向过滤ADV Name开关
    mk_wb_taskReadFilterAdvNameListOperation,           //读取ADV Name过滤列表
    mk_wb_taskReadFilterByBeaconStatusOperation,        //读取iBeacon类型过滤开关
    mk_wb_taskReadFilterByBeaconMajorRangeOperation,    //读取iBeacon类型Major范围
    mk_wb_taskReadFilterByBeaconMinorRangeOperation,    //读取iBeacon类型Minor范围
    mk_wb_taskReadFilterByBeaconUUIDOperation,          //读取iBeacon类型UUID
    mk_wb_taskReadFilterByUIDStatusOperation,                //读取UID类型过滤开关
    mk_wb_taskReadFilterByUIDNamespaceIDOperation,           //读取UID类型过滤的Namespace ID
    mk_wb_taskReadFilterByUIDInstanceIDOperation,            //读取UID类型过滤的Instance ID
    mk_wb_taskReadFilterByURLStatusOperation,               //读取URL类型过滤开关
    mk_wb_taskReadFilterByURLContentOperation,              //读取URL过滤的内容
    mk_wb_taskReadFilterByTLMStatusOperation,               //读取TLM过滤开关
    mk_wb_taskReadFilterByTLMVersionOperation,              //读取TLM过滤类型
    mk_wb_taskReadFilterByBXPBeaconStatusOperation,      //读取BXP-iBeacon类型过滤开关
    mk_wb_taskReadFilterByBXPBeaconMajorRangeOperation,    //读取BXP-iBeacon类型Major范围
    mk_wb_taskReadFilterByBXPBeaconMinorRangeOperation,    //读取BXP-iBeacon类型Minor范围
    mk_wb_taskReadFilterByBXPBeaconUUIDOperation,          //读取BXP-iBeacon类型UUID
    mk_wb_taskReadBXPAccFilterStatusOperation,          //读取BeaconX Pro-ACC设备过滤开关
    mk_wb_taskReadBXPTHFilterStatusOperation,           //读取BeaconX Pro-T&H设备过滤开关
    mk_wb_taskReadBXPDeviceInfoFilterStatusOperation,       //读取BXP-DeviceInfo过滤条件开关
    mk_wb_taskReadBXPButtonFilterStatusOperation,           //读取BXP-Button过滤条件开关
    mk_wb_taskReadBXPButtonAlarmFilterStatusOperation,      //读取BXP-Button报警过滤开关
    mk_wb_taskReadFilterByBXPTagIDStatusOperation,         //读取BXP-T&S TagID类型开关
    mk_wb_taskReadPreciseMatchTagIDStatusOperation,        //读取BXP-T&S TagID类型精准过滤tagID开关
    mk_wb_taskReadReverseFilterTagIDStatusOperation,    //读取读取BXP-T&S TagID类型反向过滤tagID开关
    mk_wb_taskReadFilterBXPTagIDListOperation,             //读取BXP-T&S TagID过滤规则
    mk_wb_taskReadFilterBXPTofStatusOperation,              //读取BXP-TOF设备过滤开关
    mk_wb_taskReadFilterBXPTofMfgCodeListOperation,         //读取BXP-TOF设备过滤MFG code
    mk_wb_taskReadFilterByPirStatusOperation,           //读取PIR过滤开关
    mk_wb_taskReadFilterByPirDetectionStatusOperation,  //读取PIR设备过滤sensor_detection_status
    mk_wb_taskReadFilterByPirSensorSensitivityOperation,    //读取PIR设备过滤sensor_sensitivity
    mk_wb_taskReadFilterByPirDoorStatusOperation,           //读取PIR设备过滤door_status
    mk_wb_taskReadFilterByPirDelayResponseStatusOperation,  //读取PIR设备过滤delay_response_status
    mk_wb_taskReadFilterByPirMajorRangeOperation,           //读取PIR设备Major过滤范围
    mk_wb_taskReadFilterByPirMinorRangeOperation,           //读取PIR设备Minor过滤范围
    mk_wb_taskReadFilterByNanoBeaconStatusOperation,        //读取NanoBeaconInfo类型过滤开关
    mk_wb_taskReadFilterByNanoBeaconAdvTypeOperation,       //读取NanoBeaconInfo类型过滤ADV TYPE
    mk_wb_taskReadFilterByNanoBeaconTriggerStatusOperation, //读取NanoBeaconInfo类型过滤Trigger Status
    mk_wb_taskReadFilterByOtherStatusOperation,         //读取Other过滤条件开关
    mk_wb_taskReadFilterByOtherRelationshipOperation,   //读取Other过滤条件的逻辑关系
    mk_wb_taskReadFilterByOtherConditionsOperation,     //读取Other的过滤条件列表
    
#pragma mark - 定位参数读取
    mk_wb_taskReadGpsLimitUploadStatusOperation,        //读取GPS极限上传开关
    mk_wb_taskReadOutdoorBLEReportIntervalOperation,    //读取室外蓝牙定位上报间隔
    mk_wb_taskReadOutdoorGPSReportIntervalOperation,    //读取室外GPS定位上报间隔
    mk_wb_taskReadBluetoothFixMechanismOperation,   //读取蓝牙定位机制
    mk_wb_taskReadBlePositioningTimeoutOperation,   //读取蓝牙定位超时时间
    mk_wb_taskReadBlePositioningNumberOfMacOperation,   //读取蓝牙定位成功MAC数量
    mk_wb_taskReadBeaconVoltageReportInBleFixOperation, //读取蓝牙beacon电压上报开关
    mk_wb_taskReadBleFailureDateReportOperation,        //读取在BLE+GPS策略下上报BLE定位失败数据开关
    mk_wb_taskReadGPSFixPositioningTimeoutOperation,    //读取GPS定位超时时间
    mk_wb_taskReadGPSFixPDOPOperation,                  //读取GPS定位PDOP
    mk_wb_taskReadGPSFixExtraPositioningDurationOperation,  //读取L76K_GPS首次定位额外超时时间
    mk_wb_taskReadGPSGNSSStatelliteDataReportStatusOperation,   //读取L76K_GPS定位成功时上报卫星信号强度开关
    
#pragma mark - 设备控制参数配置
    mk_wb_taskPowerOffOperation,                        //关机
    mk_wb_taskRestartDeviceOperation,                   //配置设备重新入网
    mk_wb_taskFactoryResetOperation,                    //设备恢复出厂设置
    mk_wb_taskMotorStateResetOperation,                 //马达异常状态清除
    mk_wb_taskConfigDeviceTimeOperation,                //配置时间戳
    mk_wb_taskConfigTimeZoneOperation,                  //配置时区
    mk_wb_taskConfigHeartbeatIntervalOperation,         //配置设备心跳间隔
    mk_wb_taskConfigIndicatorSettingsOperation,         //配置指示灯开关状态
    mk_wb_taskConfigHallPowerOffStatusOperation,        //配置霍尔关机功能
    mk_wb_taskConfigShutdownPayloadStatusOperation,     //配置关机信息上报状态
    mk_wb_taskConfigThreeAxisWakeupConditionsOperation,         //配置三轴唤醒条件
    mk_wb_taskConfigThreeAxisMotionParametersOperation,         //配置运动检测判断
    mk_wb_taskConfigVibrationIntensityTypeOperation,            //配置马达震动强度
    
#pragma mark - 电池参数
    mk_wb_taskBatteryResetOperation,                    //清除电池电量数据
    mk_wb_taskConfigLowPowerPromptOperation,            //配置低电百分比
    mk_wb_taskConfigLowPowerPayloadStatusOperation,     //配置低电触发心跳开关状态
    mk_wb_taskConfigLowPowerPayloadIntervalOperation,   //配置低电状态下低电信息包上报间隔
    mk_wb_taskConfigAutoPowerOnAfterChargingOperation,  //配置充电自动开机功能
    
#pragma mark - 蓝牙参数配置
    mk_wb_taskConfigNeedPasswordOperation,              //配置是否需要连接密码
    mk_wb_taskConfigPasswordOperation,                  //配置连接密码
    mk_wb_taskConfigBroadcastTimeoutOperation,          //配置蓝牙广播超时时间
    mk_wb_taskConfigBeaconStatusOperation,              //配置Beacon模式开关
    mk_wb_taskConfigAdvIntervalOperation,               //配置广播间隔
    mk_wb_taskConfigTxPowerOperation,                   //配置蓝牙TX Power
    mk_wb_taskConfigDeviceNameOperation,                //配置蓝牙广播名称
    
#pragma mark - 配置模式相关参数
    mk_wb_taskConfigWorkModeOperation,                  //配置工作模式
    mk_wb_taskConfigStandbyModePositioningStrategyOperation,        //配置待机模式定位策略
    mk_wb_taskConfigPeriodicModePositioningStrategyOperation,       //配置定期模式定位策略
    mk_wb_taskConfigPeriodicModeReportIntervalOperation,            //配置定期模式上报间隔
    mk_wb_taskConfigTimingModePositioningStrategyOperation,         //配置定时模式定位策略
    mk_wb_taskConfigTimingModeReportingTimePointOperation,          //配置定时模式时间点
    mk_wb_taskConfigMotionModeEventsNotifyEventOnStartOperation,    //配置运动模式-运动开始事件信息开关
    mk_wb_taskConfigMotionModeEventsFixOnStartOperation,            //配置运动模式-运动开始定位开关
    mk_wb_taskConfigMotionModePosStrategyOnStartOperation,          //配置运动开始定位策略
    mk_wb_taskConfigMotionModeNumberOfFixOnStartOperation,          //配置运动开始定位上报次数
    mk_wb_taskConfigMotionModeEventsNotifyEventInTripOperation,     //配置运动模式-运动中事件信息开关
    mk_wb_taskConfigMotionModeEventsFixInTripOperation,             //配置运动模式-运动中定位开关
    mk_wb_taskConfigMotionModePosStrategyInTripOperation,           //配置运动中定位策略
    mk_wb_taskConfigMotionModeReportIntervalInTripOperation,        //配置运动中定位间隔
    mk_wb_taskConfigMotionModeEventsNotifyEventOnEndOperation,      //配置运动模式-运动结束事件信息开关
    mk_wb_taskConfigMotionModeEventsFixOnEndOperation,              //配置运动模式-运动结束定位开关
    mk_wb_taskConfigMotionModePosStrategyOnEndOperation,            //配置运动结束定位策略
    mk_wb_taskConfigMotionModeReportIntervalOnEndOperation,         //配置运动结束定位间隔
    mk_wb_taskConfigMotionModeNumberOfFixOnEndOperation,            //配置运动结束定位次数
    mk_wb_taskConfigMotionModeTripEndTimeoutOperation,              //配置运动结束判断时间
    mk_wb_taskConfigMotionModeEventsFixOnStationaryStateOperation,  //配置运动模式-静止定位开关
    mk_wb_taskConfigPosStrategyOnStationaryOperation,               //配置运动静止状态定位策略
    mk_wb_taskConfigReportIntervalOnStationaryOperation,            //配置运动禁止状态上报间隔
    mk_wb_taskConfigTimeSegmentedModeStrategyOperation,             //配置定时+定期模式-定位策略
    mk_wb_taskConfigTimeSegmentedModeTimePeriodSettingOperation,    //配置定时+定期模式-定时时间段

#pragma mark - 蓝牙扫描过滤参数配置
    mk_wb_taskConfigRssiFilterValueOperation,           //配置rssi过滤规则
    mk_wb_taskConfigFilterRelationshipOperation,        //配置广播内容过滤逻辑
    mk_wb_taskConfigFilterByMacPreciseMatchOperation,   //配置精准过滤MAC开关
    mk_wb_taskConfigFilterByMacReverseFilterOperation,  //配置反向过滤MAC开关
    mk_wb_taskConfigFilterMACAddressListOperation,      //配置MAC过滤规则
    mk_wb_taskConfigFilterByAdvNamePreciseMatchOperation,   //配置精准过滤Adv Name开关
    mk_wb_taskConfigFilterByAdvNameReverseFilterOperation,  //配置反向过滤Adv Name开关
    mk_wb_taskConfigFilterAdvNameListOperation,             //配置Adv Name过滤规则
    mk_wb_taskConfigFilterByBeaconStatusOperation,          //配置iBeacon类型过滤开关
    mk_wb_taskConfigFilterByBeaconMajorOperation,           //配置iBeacon类型过滤的Major范围
    mk_wb_taskConfigFilterByBeaconMinorOperation,           //配置iBeacon类型过滤的Minor范围
    mk_wb_taskConfigFilterByBeaconUUIDOperation,            //配置iBeacon类型过滤的UUID
    mk_wb_taskConfigFilterByUIDStatusOperation,                 //配置UID类型过滤的开关状态
    mk_wb_taskConfigFilterByUIDNamespaceIDOperation,            //配置UID类型过滤的Namespace ID
    mk_wb_taskConfigFilterByUIDInstanceIDOperation,             //配置UID类型过滤的Instance ID
    mk_wb_taskConfigFilterByURLStatusOperation,                 //配置URL类型过滤的开关状态
    mk_wb_taskConfigFilterByURLContentOperation,                //配置URL类型过滤的内容
    mk_wb_taskConfigFilterByTLMStatusOperation,                 //配置TLM过滤开关
    mk_wb_taskConfigFilterByTLMVersionOperation,                //配置TLM过滤数据类型
    mk_wb_taskConfigFilterByBXPBeaconStatusOperation,          //配置BXP-iBeacon类型过滤开关
    mk_wb_taskConfigFilterByBXPBeaconMajorOperation,           //配置BXP-iBeacon类型过滤的Major范围
    mk_wb_taskConfigFilterByBXPBeaconMinorOperation,           //配置BXP-iBeacon类型过滤的Minor范围
    mk_wb_taskConfigFilterByBXPBeaconUUIDOperation,            //配置BXP-iBeacon类型过滤的UUID
    mk_wb_taskConfigBXPAccFilterStatusOperation,            //配置BeaconX Pro-ACC设备过滤开关
    mk_wb_taskConfigBXPTHFilterStatusOperation,             //配置BeaconX Pro-TH设备过滤开关
    mk_wb_taskConfigFilterByBXPDeviceInfoStatusOperation,       //配置BXP-DeviceInfo过滤开关
    mk_wb_taskConfigFilterByBXPButtonStatusOperation,           //配置BXP-Button过滤开关
    mk_wb_taskConfigFilterByBXPButtonAlarmStatusOperation,      //配置BXP-Button类型过滤内容
    mk_wb_taskConfigFilterByBXPTagIDStatusOperation,            //配置BXP-T&S TagID类型过滤开关
    mk_wb_taskConfigPreciseMatchTagIDStatusOperation,           //配置BXP-T&S TagID类型精准过滤Tag-ID开关
    mk_wb_taskConfigReverseFilterTagIDStatusOperation,          //配置BXP-T&S TagID类型反向过滤Tag-ID开关
    mk_wb_taskConfigFilterBXPTagIDListOperation,                //配置BXP-T&S TagID过滤规则
    mk_wb_taskConfigFilterByTofStatusOperation,                 //配置BXP-TOF设备过滤开关
    mk_wb_taskConfigFilterBXPTofListOperation,                  //配置BXP-TOF设备过滤开关
    mk_wb_taskConfigFilterByPirStatusOperation,             //配置PIR设备过滤开关
    mk_wb_taskConfigFilterByPirDetectionStatusOperation,    //配置PIR设备过滤sensor_detection_status
    mk_wb_taskConfigFilterByPirSensorSensitivityOperation,  //配置PIR设备过滤sensor_sensitivity
    mk_wb_taskConfigFilterByPirDoorStatusOperation,         //配置PIR设备过滤door_status
    mk_wb_taskConfigFilterByPirDelayResponseStatusOperation,    //配置PIR设备过滤delay_response_status
    mk_wb_taskConfigFilterByPirMajorOperation,                  //配置PIR设备Major过滤范围
    mk_wb_taskConfigFilterByPirMinorOperation,                  //配置PIR设备Minor过滤范围
    mk_wb_taskConfigFilterByNanoBeaconStatusOperation,          //配置NanoBeaconInfo类型过滤开关
    mk_wb_taskConfigFilterByNanoBeaconAdvTypeOperation,         //配置NanoBeaconInfo类型过滤ADV TYPE
    mk_wb_taskConfigFilterByNanoBeaconTriggerStatusOperation,   //配置NanoBeaconInfo类型过滤Trigger Status
    mk_wb_taskConfigFilterByOtherStatusOperation,           //配置Other过滤关系开关
    mk_wb_taskConfigFilterByOtherRelationshipOperation,     //配置Other过滤条件逻辑关系
    mk_wb_taskConfigFilterByOtherConditionsOperation,       //配置Other过滤条件列表
    
#pragma mark - 密码特征
    mk_wb_connectPasswordOperation,             //连接设备时候发送密码
    
#pragma mark - 设备LoRa参数读取
    mk_wb_taskReadLorawanNetworkStatusOperation,    //读取LoRaWAN网络状态
    mk_wb_taskReadLorawanRegionOperation,           //读取LoRaWAN频段
    mk_wb_taskReadLorawanModemOperation,            //读取LoRaWAN入网类型
    mk_wb_taskReadLorawanDEVEUIOperation,           //读取LoRaWAN DEVEUI
    mk_wb_taskReadLorawanAPPEUIOperation,           //读取LoRaWAN APPEUI
    mk_wb_taskReadLorawanAPPKEYOperation,           //读取LoRaWAN APPKEY
    mk_wb_taskReadLorawanDEVADDROperation,          //读取LoRaWAN DEVADDR
    mk_wb_taskReadLorawanAPPSKEYOperation,          //读取LoRaWAN APPSKEY
    mk_wb_taskReadLorawanNWKSKEYOperation,          //读取LoRaWAN NWKSKEY
    mk_wb_taskReadLorawanADRACKLimitOperation,              //读取ADR_ACK_LIMIT
    mk_wb_taskReadLorawanADRACKDelayOperation,              //读取ADR_ACK_DELAY
    mk_wb_taskReadLorawanCHOperation,               //读取LoRaWAN CH
    mk_wb_taskReadLorawanDROperation,               //读取LoRaWAN DR
    mk_wb_taskReadLorawanUplinkStrategyOperation,   //读取LoRaWAN数据发送策略
    mk_wb_taskReadLorawanDutyCycleStatusOperation,  //读取dutycyle
    mk_wb_taskReadLorawanDevTimeSyncIntervalOperation,  //读取同步时间同步间隔
    mk_wb_taskReadLorawanNetworkCheckIntervalOperation, //读取网络确认间隔
    mk_wb_taskReadDeviceInfoPayloadDataOperation,           //读取设备信息包上行配置
    mk_wb_taskReadHeartbeatPayloadDataOperation,            //读取心跳包上行配置
    mk_wb_taskReadLowPowerPayloadDataOperation,             //读取低电包上行配置
    mk_wb_taskReadEventPayloadDataOperation,                //读取事件信息包上行配置
    mk_wb_taskReadPositioningPayloadDataOperation,          //读取定位包上行配置
    mk_wb_taskReadGPSLimitPayloadDataOperation,             //读取GPS极限定位包上行配置
    
#pragma mark - 辅助功能读取
    mk_wb_taskReadDownlinkPositioningStrategyOperation,     //读取下行请求定位策略
    mk_wb_taskReadManDownDetectionOperation,                //读取闲置功能使能
    mk_wb_taskReadManDownDetectionTimeoutOperation,            //读取Man Down检测超时时间
    mk_wb_taskReadManDownDetectionStrategyOperation,        //读取Man Down定位策略
    mk_wb_taskReadManDownDetectionReportIntervalOperation,  //读取Man Down的定位数据上报间隔
    mk_wb_taskReadNotifyEventOnManDownStartOperation,       //读取ManDown开始事件开关
    mk_wb_taskReadNotifyEventOnManDownEndOperation,       //读取ManDown结束事件开关
    mk_wb_taskReadAlarm1TriggerModeOperation,               //读取Alarm1触发方式
    mk_wb_taskReadAlarm1ExitTimeOperation,                  //读取Alarm1退出需要长按时间
    mk_wb_taskReadAlarm1PositioningStrategyOperation,       //读取Alarm1定位策略
    mk_wb_taskReadAlarm1ReportIntervalOperation,            //读取Alarm1定位上报间隔
    mk_wb_taskReadAlarm1EventStartOperation,                //读取Alarm1开始事件通知
    mk_wb_taskReadAlarm1EventEndOperation,                  //读取Alarm1结束事件通知
    mk_wb_taskReadAlarm1ReportingDataLogicOperation,        //读取Alarm1自动退出方式
    mk_wb_taskReadAlarm1ExitByReportMaxCountOperation,      //读取事件类型1按次数退出状态下定位次数
    mk_wb_taskReadAlarm1ExitByReportIntervalOperation,      //读取事件类型1按次数退出状态下上报间隔
    mk_wb_taskReadAlarm1ExitByAlarmMaxDurationOperation,    //读取事件类型1按超时时间退出状态下时长
    mk_wb_taskReadAlarm1ExitByAlarmReportIntervalOperation, //读取事件类型1按超时时间退出状态下上报间隔
    
    mk_wb_taskReadAlarm2TriggerModeOperation,               //读取Alarm2触发方式
    mk_wb_taskReadAlarm2ExitTimeOperation,                  //读取Alarm2退出需要长按时间
    mk_wb_taskReadAlarm2PositioningStrategyOperation,       //读取Alarm2定位策略
    mk_wb_taskReadAlarm2ReportIntervalOperation,            //读取Alarm2定位上报间隔
    mk_wb_taskReadAlarm2EventStartOperation,                //读取Alarm2开始事件通知
    mk_wb_taskReadAlarm2EventEndOperation,                  //读取Alarm2结束事件通知
    mk_wb_taskReadAlarm2ReportingDataLogicOperation,        //读取Alarm2自动退出方式
    mk_wb_taskReadAlarm2ExitByReportMaxCountOperation,      //读取事件类型2按次数退出状态下定位次数
    mk_wb_taskReadAlarm2ExitByReportIntervalOperation,      //读取事件类型2按次数退出状态下上报间隔
    mk_wb_taskReadAlarm2ExitByAlarmMaxDurationOperation,    //读取事件类型2按超时时间退出状态下时长
    mk_wb_taskReadAlarm2ExitByAlarmReportIntervalOperation, //读取事件类型2按超时时间退出状态下上报间隔
    
#pragma mark - 设备LoRa参数配置
    mk_wb_taskConfigRegionOperation,                    //配置LoRaWAN的region
    mk_wb_taskConfigModemOperation,                     //配置LoRaWAN的入网类型
    mk_wb_taskConfigDEVEUIOperation,                    //配置LoRaWAN的devEUI
    mk_wb_taskConfigAPPEUIOperation,                    //配置LoRaWAN的appEUI
    mk_wb_taskConfigAPPKEYOperation,                    //配置LoRaWAN的appKey
    mk_wb_taskConfigDEVADDROperation,                   //配置LoRaWAN的DevAddr
    mk_wb_taskConfigAPPSKEYOperation,                   //配置LoRaWAN的APPSKEY
    mk_wb_taskConfigNWKSKEYOperation,                   //配置LoRaWAN的NwkSKey
    mk_wb_taskConfigLorawanADRACKLimitOperation,        //配置ADR_ACK_LIMIT
    mk_wb_taskConfigLorawanADRACKDelayOperation,        //配置ADR_ACK_DELAY
    mk_wb_taskConfigCHValueOperation,                   //配置LoRaWAN的CH值
    mk_wb_taskConfigDRValueOperation,                   //配置LoRaWAN的DR值
    mk_wb_taskConfigUplinkStrategyOperation,            //配置LoRaWAN数据发送策略
    mk_wb_taskConfigDutyCycleStatusOperation,           //配置LoRaWAN的duty cycle
    mk_wb_taskConfigTimeSyncIntervalOperation,          //配置LoRaWAN的同步指令间隔
    mk_wb_taskConfigNetworkCheckIntervalOperation,      //配置LoRaWAN的LinkCheckReq间隔
    mk_wb_taskConfigDeviceInfoPayloadOperation,         //配置设备信息包上行配置
    mk_wb_taskConfigHeartbeatPayloadOperation,          //配置心跳包上行配置
    mk_wb_taskConfigLowPowerPayloadOperation,           //配置低电包上行配置
    mk_wb_taskConfigEventPayloadWithMessageTypeOperation,   //配置事件信息包上行配置
    mk_wb_taskConfigPositioningPayloadOperation,        //配置定位包上行配置
    mk_wb_taskConfigGPSLimitPayloadOperation,           //配置GPS极限定位包上行配置
    
    
#pragma mark - 辅助功能配置
    mk_wb_taskConfigDownlinkPositioningStrategyyOperation,  //配置下行请求定位策略
    mk_wb_taskConfigManDownDetectionStatusOperation,            //配置闲置功能使能
    mk_wb_taskConfigManDownDetectionTimeoutOperation,              //配置Man Down检测超时时间
    mk_wb_taskConfigManDownPositioningStrategyyOperation,       //配置Man Down定位策略
    mk_wb_taskConfigManDownDetectionReportIntervalOperation,    //Man Down的定位数据上报间隔
    mk_wb_taskConfigNotifyEventOnManDownStartOperation,         //配置ManDown开始事件开关
    mk_wb_taskConfigNotifyEventOnManDownEndOperation,         //配置ManDown结束事件开关
    mk_wb_taskConfigAlarm1TriggerModeOperation,                 //配置Alarm1触发方式
    mk_wb_taskConfigAlarm1ExitTimeOperation,                    //配置Alarm1退出长按时间
    mk_wb_taskConfigAlarm1PositioningStrategyOperation,         //配置Alarm1定位策略
    mk_wb_taskConfigAlarm1ReportIntervalOperation,              //配置Alarm1定位上报间隔
    mk_wb_taskConfigAlarm1EventStartOperation,                  //配置Alarm1开始事件通知
    mk_wb_taskConfigAlarm1EventEndOperation,                    //配置Alarm1结束事件通知
    mk_wb_taskConfigAlarm1ReportingDataLogicOperation,          //配置Alarm1自动退出方式
    mk_wb_taskConfigAlarm1ExitByReportMaxCountOperation,      //配置事件类型1按次数退出状态下定位次数
    mk_wb_taskConfigAlarm1ExitByReportIntervalOperation,      //配置事件类型1按次数退出状态下上报间隔
    mk_wb_taskConfigAlarm1ExitByAlarmMaxDurationOperation,    //配置事件类型1按超时时间退出状态下时长
    mk_wb_taskConfigAlarm1ExitByAlarmReportIntervalOperation,   //配置事件类型1按超时时间退出状态下上报间隔
    
    mk_wb_taskConfigAlarm2TriggerModeOperation,                 //配置Alarm2触发方式
    mk_wb_taskConfigAlarm2ExitTimeOperation,                    //配置Alarm2退出长按时间
    mk_wb_taskConfigAlarm2PositioningStrategyOperation,         //配置Alarm2定位策略
    mk_wb_taskConfigAlarm2ReportIntervalOperation,              //配置Alarm2定位上报间隔
    mk_wb_taskConfigAlarm2EventStartOperation,                  //配置Alarm2开始事件通知
    mk_wb_taskConfigAlarm2EventEndOperation,                    //配置Alarm2结束事件通知
    mk_wb_taskConfigAlarm2ReportingDataLogicOperation,          //配置Alarm2自动退出方式
    mk_wb_taskConfigAlarm2ExitByReportMaxCountOperation,      //配置事件类型2按次数退出状态下定位次数
    mk_wb_taskConfigAlarm2ExitByReportIntervalOperation,      //配置事件类型2按次数退出状态下上报间隔
    mk_wb_taskConfigAlarm2ExitByAlarmMaxDurationOperation,    //配置事件类型2按超时时间退出状态下时长
    mk_wb_taskConfigAlarm2ExitByAlarmReportIntervalOperation,   //配置事件类型2按超时时间退出状态下上报间隔
    
#pragma mark - 定位参数配置
    mk_wb_taskConfigGpsLimitUploadStatusOperation,      //配置GPS极限上传开关
    mk_wb_taskConfigOutdoorBLEReportIntervalOperation,      //配置室外蓝牙定位上报间隔
    mk_wb_taskConfigOutdoorGPSReportIntervalOperation,      //配置室外GPS定位上报间隔
    mk_wb_taskConfigBluetoothFixMechanismOperation,     //配置蓝牙定位机制
    mk_wb_taskConfigBlePositioningTimeoutOperation,     //配置蓝牙定位超时时间
    mk_wb_taskConfigBlePositioningNumberOfMacOperation,     //配置蓝牙定位mac数量
    mk_wb_taskConfigBeaconVoltageReportInBleFixStatusOperation, //配置蓝牙beacon电压上报开关
    mk_wb_taskConfigBleFailureDateReportOperation,              //配置在BLE+GPS策略下上报BLE定位失败数据开关
    mk_wb_taskConfigGPSFixPositioningTimeoutOperation,      //配置GPS定位超时时间
    mk_wb_taskConfigGPSFixPDOPOperation,                    //配置GPS定位PDOP
    mk_wb_taskConfigGPSFixExtraPositioningDurationOperation,    //配置L76K_GPS首次定位额外超时时间
    mk_wb_taskConfigGPSGNSSStatelliteDataReportStatusOperation, //配置L76K_GPS定位成功时上报卫星信号强度开关
};
