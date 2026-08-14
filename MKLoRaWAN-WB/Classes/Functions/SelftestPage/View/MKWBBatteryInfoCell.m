//
//  MKWBBatteryInfoCell.m
//  MKLoRaWAN-WB_Example
//
//  Created by aa on 2025/1/14.
//  Copyright © 2025 lovexiaoxia. All rights reserved.
//

#import "MKWBBatteryInfoCell.h"

#import "Masonry.h"

#import "MKMacroDefines.h"
#import "UIView+MKAdd.h"

#import "MKCustomUIAdopter.h"

@implementation MKWBBatteryInfoCellModel
@end

@interface MKWBBatteryInfoCell ()

@property (nonatomic, strong)UILabel *msgLabel;

@property (nonatomic, strong)UILabel *workTimeLabel;

@property (nonatomic, strong)UILabel *advCountLabel;

@property (nonatomic, strong)UILabel *blePostionLabel;

@property (nonatomic, strong)UILabel *gpsPostionLabel;

@property (nonatomic, strong)UILabel *axisPostionLabel;

@property (nonatomic, strong)UILabel *motorVibrationTimesLabel;

@property (nonatomic, strong)UILabel *redLightTimesLabel;

@property (nonatomic, strong)UILabel *greenLightTimesLabel;

@property (nonatomic, strong)UILabel *blueLightTimesLabel;

@property (nonatomic, strong)UILabel *loraSendCountLabel;

@property (nonatomic, strong)UILabel *loraPowerLabel;

@property (nonatomic, strong)UILabel *batteryPowerLabel;

// ========== 新增四个Label ==========
@property (nonatomic, strong)UILabel *alarm1TotalTimeLabel;

@property (nonatomic, strong)UILabel *alarm2TotalTimeLabel;

@property (nonatomic, strong)UILabel *motionStationaryTimesLabel;

@property (nonatomic, strong)UILabel *motionMovedTimesLabel;

@end

@implementation MKWBBatteryInfoCell

+ (MKWBBatteryInfoCell *)initCellWithTableView:(UITableView *)tableView {
    MKWBBatteryInfoCell *cell = [tableView dequeueReusableCellWithIdentifier:@"MKWBBatteryInfoCellIdenty"];
    if (!cell) {
        cell = [[MKWBBatteryInfoCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:@"MKWBBatteryInfoCellIdenty"];
    }
    return cell;
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        [self.contentView addSubview:self.msgLabel];
        [self.contentView addSubview:self.workTimeLabel];
        [self.contentView addSubview:self.advCountLabel];
        [self.contentView addSubview:self.axisPostionLabel];
        [self.contentView addSubview:self.blePostionLabel];
        [self.contentView addSubview:self.gpsPostionLabel];
        [self.contentView addSubview:self.loraPowerLabel];
        [self.contentView addSubview:self.loraSendCountLabel];
        [self.contentView addSubview:self.batteryPowerLabel];
        [self.contentView addSubview:self.motorVibrationTimesLabel];
        [self.contentView addSubview:self.redLightTimesLabel];
        [self.contentView addSubview:self.greenLightTimesLabel];
        [self.contentView addSubview:self.blueLightTimesLabel];
        
        // ========== 新增四个Label添加到contentView ==========
        [self.contentView addSubview:self.alarm1TotalTimeLabel];
        [self.contentView addSubview:self.alarm2TotalTimeLabel];
        [self.contentView addSubview:self.motionStationaryTimesLabel];
        [self.contentView addSubview:self.motionMovedTimesLabel];
    }
    return self;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    [self.msgLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.right.mas_equalTo(-15.f);
        make.top.mas_equalTo(10.f);
        make.height.mas_equalTo(MKFont(15.f).lineHeight);
    }];
    [self.workTimeLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.right.mas_equalTo(-15.f);
        make.top.mas_equalTo(self.msgLabel.mas_bottom).mas_offset(10.f);
        make.height.mas_equalTo(MKFont(13.f).lineHeight);
    }];
    [self.advCountLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.right.mas_equalTo(-15.f);
        make.top.mas_equalTo(self.workTimeLabel.mas_bottom).mas_offset(10.f);
        make.height.mas_equalTo(MKFont(13.f).lineHeight);
    }];
    [self.blePostionLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.right.mas_equalTo(-15.f);
        make.top.mas_equalTo(self.advCountLabel.mas_bottom).mas_offset(10.f);
        make.height.mas_equalTo(MKFont(13.f).lineHeight);
    }];
    [self.gpsPostionLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.right.mas_equalTo(-15.f);
        make.top.mas_equalTo(self.blePostionLabel.mas_bottom).mas_offset(10.f);
        make.height.mas_equalTo(MKFont(13.f).lineHeight);
    }];
    [self.axisPostionLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.right.mas_equalTo(-15.f);
        make.top.mas_equalTo(self.gpsPostionLabel.mas_bottom).mas_offset(10.f);
        make.height.mas_equalTo(MKFont(13.f).lineHeight);
    }];
    [self.motorVibrationTimesLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.right.mas_equalTo(-15.f);
        make.top.mas_equalTo(self.axisPostionLabel.mas_bottom).mas_offset(10.f);
        make.height.mas_equalTo(MKFont(13.f).lineHeight);
    }];
    [self.redLightTimesLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.right.mas_equalTo(-15.f);
        make.top.mas_equalTo(self.motorVibrationTimesLabel.mas_bottom).mas_offset(10.f);
        make.height.mas_equalTo(MKFont(13.f).lineHeight);
    }];
    [self.greenLightTimesLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.right.mas_equalTo(-15.f);
        make.top.mas_equalTo(self.redLightTimesLabel.mas_bottom).mas_offset(10.f);
        make.height.mas_equalTo(MKFont(13.f).lineHeight);
    }];
    [self.blueLightTimesLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.right.mas_equalTo(-15.f);
        make.top.mas_equalTo(self.greenLightTimesLabel.mas_bottom).mas_offset(10.f);
        make.height.mas_equalTo(MKFont(13.f).lineHeight);
    }];
    
    // ========== 新增四个Label的布局 ==========
    [self.alarm1TotalTimeLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.right.mas_equalTo(-15.f);
        make.top.mas_equalTo(self.blueLightTimesLabel.mas_bottom).mas_offset(10.f);
        make.height.mas_equalTo(MKFont(13.f).lineHeight);
    }];
    [self.alarm2TotalTimeLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.right.mas_equalTo(-15.f);
        make.top.mas_equalTo(self.alarm1TotalTimeLabel.mas_bottom).mas_offset(10.f);
        make.height.mas_equalTo(MKFont(13.f).lineHeight);
    }];
    [self.motionStationaryTimesLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.right.mas_equalTo(-15.f);
        make.top.mas_equalTo(self.alarm2TotalTimeLabel.mas_bottom).mas_offset(10.f);
        make.height.mas_equalTo(MKFont(13.f).lineHeight);
    }];
    [self.motionMovedTimesLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.right.mas_equalTo(-15.f);
        make.top.mas_equalTo(self.motionStationaryTimesLabel.mas_bottom).mas_offset(10.f);
        make.height.mas_equalTo(MKFont(13.f).lineHeight);
    }];
    
    // 原有布局继续
    [self.loraSendCountLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.right.mas_equalTo(-15.f);
        make.top.mas_equalTo(self.motionMovedTimesLabel.mas_bottom).mas_offset(10.f);
        make.height.mas_equalTo(MKFont(13.f).lineHeight);
    }];
    [self.loraPowerLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.right.mas_equalTo(-15.f);
        make.top.mas_equalTo(self.loraSendCountLabel.mas_bottom).mas_offset(10.f);
        make.height.mas_equalTo(MKFont(13.f).lineHeight);
    }];
    [self.batteryPowerLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.right.mas_equalTo(-15.f);
        make.top.mas_equalTo(self.loraPowerLabel.mas_bottom).mas_offset(10.f);
        make.height.mas_equalTo(MKFont(13.f).lineHeight);
    }];
}

#pragma mark - setter
- (void)setDataModel:(MKWBBatteryInfoCellModel *)dataModel {
    _dataModel = nil;
    _dataModel = dataModel;
    if (!_dataModel || ![_dataModel isKindOfClass:MKWBBatteryInfoCellModel.class]) {
        return;
    }
    self.msgLabel.text = SafeStr(_dataModel.msg);
    self.workTimeLabel.text = [SafeStr(_dataModel.workTimes) stringByAppendingString:@" s"];
    self.advCountLabel.text = [SafeStr(_dataModel.advCount) stringByAppendingString:@" times"];
    self.blePostionLabel.text = [SafeStr(_dataModel.blePostionTimes) stringByAppendingString:@" s"];
    self.gpsPostionLabel.text = [SafeStr(_dataModel.gpsPostionTimes) stringByAppendingString:@" s"];
    self.axisPostionLabel.text = [SafeStr(_dataModel.axisWakeupTimes) stringByAppendingString:@" s"];
    self.motorVibrationTimesLabel.text = [SafeStr(_dataModel.motorVibrationTimes) stringByAppendingString:@" s"];
    self.redLightTimesLabel.text = [SafeStr(_dataModel.redLightTimes) stringByAppendingString:@" s"];
    self.greenLightTimesLabel.text = [SafeStr(_dataModel.greenLightTimes) stringByAppendingString:@" s"];
    self.blueLightTimesLabel.text = [SafeStr(_dataModel.blueLightTimes) stringByAppendingString:@" s"];
    
    // ========== 新增四个Label赋值 ==========
    self.alarm1TotalTimeLabel.text = [SafeStr(_dataModel.alarm1TotalTime) stringByAppendingString:@" s"];
    self.alarm2TotalTimeLabel.text = [SafeStr(_dataModel.alarm2TotalTime) stringByAppendingString:@" s"];
    self.motionStationaryTimesLabel.text = [SafeStr(_dataModel.motionStationaryTimes) stringByAppendingString:@" times"];
    self.motionMovedTimesLabel.text = [SafeStr(_dataModel.motionMovedTimes) stringByAppendingString:@" times"];
    
    self.loraSendCountLabel.text = [SafeStr(_dataModel.loraSendCount) stringByAppendingString:@" times"];
    self.loraPowerLabel.text = [SafeStr(_dataModel.loraPowerConsumption) stringByAppendingString:@" mAS"];
    self.batteryPowerLabel.text = [NSString stringWithFormat:@"%.3f %@",([_dataModel.batteryPower integerValue] * 0.001),@"mAH"];
}

#pragma mark - getter
- (UILabel *)msgLabel {
    if (!_msgLabel) {
        _msgLabel = [[UILabel alloc] init];
        _msgLabel.textColor = DEFAULT_TEXT_COLOR;
        _msgLabel.textAlignment = NSTextAlignmentLeft;
        _msgLabel.font = MKFont(15.f);
    }
    return _msgLabel;
}

- (UILabel *)workTimeLabel {
    if (!_workTimeLabel) {
        _workTimeLabel = [self fetchValueLabel];
    }
    return _workTimeLabel;
}

- (UILabel *)advCountLabel {
    if (!_advCountLabel) {
        _advCountLabel = [self fetchValueLabel];
    }
    return _advCountLabel;
}

- (UILabel *)axisPostionLabel {
    if (!_axisPostionLabel) {
        _axisPostionLabel = [self fetchValueLabel];
    }
    return _axisPostionLabel;
}

- (UILabel *)blePostionLabel {
    if (!_blePostionLabel) {
        _blePostionLabel = [self fetchValueLabel];
    }
    return _blePostionLabel;
}

- (UILabel *)gpsPostionLabel {
    if (!_gpsPostionLabel) {
        _gpsPostionLabel = [self fetchValueLabel];
    }
    return _gpsPostionLabel;
}

- (UILabel *)loraSendCountLabel {
    if (!_loraSendCountLabel) {
        _loraSendCountLabel = [self fetchValueLabel];
    }
    return _loraSendCountLabel;
}

- (UILabel *)loraPowerLabel {
    if (!_loraPowerLabel) {
        _loraPowerLabel = [self fetchValueLabel];
    }
    return _loraPowerLabel;
}

- (UILabel *)batteryPowerLabel {
    if (!_batteryPowerLabel) {
        _batteryPowerLabel = [self fetchValueLabel];
    }
    return _batteryPowerLabel;
}

- (UILabel *)motorVibrationTimesLabel {
    if (!_motorVibrationTimesLabel) {
        _motorVibrationTimesLabel = [self fetchValueLabel];
    }
    return _motorVibrationTimesLabel;
}

- (UILabel *)redLightTimesLabel {
    if (!_redLightTimesLabel) {
        _redLightTimesLabel = [self fetchValueLabel];
    }
    return _redLightTimesLabel;
}

- (UILabel *)blueLightTimesLabel {
    if (!_blueLightTimesLabel) {
        _blueLightTimesLabel = [self fetchValueLabel];
    }
    return _blueLightTimesLabel;
}

- (UILabel *)greenLightTimesLabel {
    if (!_greenLightTimesLabel) {
        _greenLightTimesLabel = [self fetchValueLabel];
    }
    return _greenLightTimesLabel;
}

// ========== 新增四个Label的getter ==========
- (UILabel *)alarm1TotalTimeLabel {
    if (!_alarm1TotalTimeLabel) {
        _alarm1TotalTimeLabel = [self fetchValueLabel];
    }
    return _alarm1TotalTimeLabel;
}

- (UILabel *)alarm2TotalTimeLabel {
    if (!_alarm2TotalTimeLabel) {
        _alarm2TotalTimeLabel = [self fetchValueLabel];
    }
    return _alarm2TotalTimeLabel;
}

- (UILabel *)motionStationaryTimesLabel {
    if (!_motionStationaryTimesLabel) {
        _motionStationaryTimesLabel = [self fetchValueLabel];
    }
    return _motionStationaryTimesLabel;
}

- (UILabel *)motionMovedTimesLabel {
    if (!_motionMovedTimesLabel) {
        _motionMovedTimesLabel = [self fetchValueLabel];
    }
    return _motionMovedTimesLabel;
}

- (UILabel *)fetchValueLabel {
    UILabel *label = [[UILabel alloc] init];
    label.textColor = DEFAULT_TEXT_COLOR;
    label.textAlignment = NSTextAlignmentLeft;
    label.font = MKFont(13.f);
    return label;
}

@end
