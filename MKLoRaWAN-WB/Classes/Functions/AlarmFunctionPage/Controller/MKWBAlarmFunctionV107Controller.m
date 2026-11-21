//
//  MKWBAlarmFunctionV107Controller.m
//  MKLoRaWAN-WB_Example
//
//  Created by aa on 2026/6/13.
//  Copyright © 2026 lovexiaoxia. All rights reserved.
//

#import "MKWBAlarmFunctionV107Controller.h"

#import "Masonry.h"

#import "MLInputDodger.h"

#import "MKMacroDefines.h"
#import "MKBaseTableView.h"
#import "UIView+MKAdd.h"

#import "MKHudManager.h"
#import "MKNormalTextCell.h"
#import "MKTextButtonCell.h"
#import "MKTextFieldCell.h"
#import "MKTextSwitchCell.h"
#import "MKTableSectionLineHeader.h"

#import "MKWBAlarmFunctionV107Model.h"

#import "MKWBAlarmFunctionCell.h"

@interface MKWBAlarmFunctionV107Controller ()<UITableViewDelegate,
UITableViewDataSource,
MKTextButtonCellDelegate,
MKTextFieldCellDelegate,
mk_textSwitchCellDelegate,
MKWBAlarmFunctionCellDelegate>

@property (nonatomic, strong)MKBaseTableView *tableView;

@property (nonatomic, strong)NSMutableArray *section0List;

@property (nonatomic, strong)NSMutableArray *section1List;

@property (nonatomic, strong)NSMutableArray *section2List;

@property (nonatomic, strong)NSMutableArray *section3List;

@property (nonatomic, strong)NSMutableArray *section4List;

@property (nonatomic, strong)NSMutableArray *section5List;

@property (nonatomic, strong)NSMutableArray *section6List;

@property (nonatomic, strong)NSMutableArray *section7List;

@property (nonatomic, strong)NSMutableArray *section8List;

@property (nonatomic, strong)NSMutableArray *section9List;

@property (nonatomic, strong)NSMutableArray *headerList;

@property (nonatomic, strong)MKWBAlarmFunctionV107Model *dataModel;

@end

@implementation MKWBAlarmFunctionV107Controller

- (void)dealloc {
    NSLog(@"MKWBAlarmFunctionV107Controller销毁");
}

- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
    self.view.shiftHeightAsDodgeViewForMLInputDodger = 50.0f;
    [self.view registerAsDodgeViewForMLInputDodgerWithOriginalY:self.view.frame.origin.y];
}

- (void)viewDidLoad {
    [super viewDidLoad];
    [self loadSubViews];
    [self readDatasFromDevice];
}

#pragma mark - super method
- (void)rightButtonMethod {
    [self saveDataToDevice];
}

#pragma mark - UITableViewDelegate
- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    return 44.f;
}

- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section {
    if (section == 0 || section == 4 || section == 6 || section == 8) {
        return 10.f;
    }
    return 0.f;
}

- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section {
    MKTableSectionLineHeader *headerView = [MKTableSectionLineHeader initHeaderViewWithTableView:tableView];
    headerView.headerModel = self.headerList[section];
    return headerView;
}

#pragma mark - UITableViewDataSource
- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return self.headerList.count;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    if (section == 0) {
        return self.section0List.count;
    }
    if (section == 1) {
        return self.section1List.count;
    }
    if (section == 2) {
        return self.section2List.count;
    }
    if (section == 3) {
        return self.section3List.count;
    }
    if (section == 4) {
        return self.section4List.count;
    }
    if (section == 5) {
        return self.section5List.count;
    }
    if (section == 6) {
        return self.section6List.count;
    }
    if (section == 7) {
        return self.section7List.count;
    }
    if (section == 8) {
        return self.section8List.count;
    }
    if (section == 9) {
        return self.section9List.count;
    }
    return 0;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    if (indexPath.section == 0) {
        MKTextButtonCell *cell = [MKTextButtonCell initCellWithTableView:tableView];
        cell.dataModel = self.section0List[indexPath.row];
        cell.delegate = self;
        return cell;
    }
    if (indexPath.section == 1) {
        MKWBAlarmFunctionCell *cell = [MKWBAlarmFunctionCell initCellWithTableView:tableView];
        cell.dataModel = self.section1List[indexPath.row];
        cell.delegate = self;
        return cell;
    }
    if (indexPath.section == 2) {
        MKTextButtonCell *cell = [MKTextButtonCell initCellWithTableView:tableView];
        cell.dataModel = self.section2List[indexPath.row];
        cell.delegate = self;
        return cell;
    }
    if (indexPath.section == 3) {
        MKTextSwitchCell *cell = [MKTextSwitchCell initCellWithTableView:tableView];
        cell.dataModel = self.section3List[indexPath.row];
        cell.delegate = self;
        return cell;
    }
    if (indexPath.section == 4) {
        MKNormalTextCell *cell = [MKNormalTextCell initCellWithTableView:tableView];
        cell.dataModel = self.section4List[indexPath.row];
        return cell;
    }
    if (indexPath.section == 5) {
        MKTextFieldCell *cell = [MKTextFieldCell initCellWithTableView:tableView];
        cell.dataModel = self.section5List[indexPath.row];
        cell.delegate = self;
        return cell;
    }
    if (indexPath.section == 6) {
        MKNormalTextCell *cell = [MKNormalTextCell initCellWithTableView:tableView];
        cell.dataModel = self.section6List[indexPath.row];
        return cell;
    }
    if (indexPath.section == 7) {
        MKTextFieldCell *cell = [MKTextFieldCell initCellWithTableView:tableView];
        cell.dataModel = self.section7List[indexPath.row];
        cell.delegate = self;
        return cell;
    }
    if (indexPath.section == 8) {
        MKNormalTextCell *cell = [MKNormalTextCell initCellWithTableView:tableView];
        cell.dataModel = self.section8List[indexPath.row];
        return cell;
    }
    MKTextFieldCell *cell = [MKTextFieldCell initCellWithTableView:tableView];
    cell.dataModel = self.section9List[indexPath.row];
    cell.delegate = self;
    return cell;
}

#pragma mark - MKTextButtonCellDelegate
/// 右侧按钮点击触发的回调事件
/// @param index 当前cell所在的index
/// @param dataListIndex 点击按钮选中的dataList里面的index
/// @param value dataList[dataListIndex]
- (void)mk_loraTextButtonCellSelected:(NSInteger)index
                        dataListIndex:(NSInteger)dataListIndex
                                value:(NSString *)value {
    if (index == 0) {
        //Alarm Trigger Mode
        MKTextButtonCellModel *cellModel = self.section0List[0];
        cellModel.dataListIndex = dataListIndex;
        self.dataModel.alarmTriggerMode = dataListIndex;
        return;
    }
    if (index == 1) {
        //Positioning Strategy Of Alarm
        MKTextButtonCellModel *cellModel = self.section2List[0];
        cellModel.dataListIndex = dataListIndex;
        self.dataModel.alarmStrategy = dataListIndex;
        return;
    }
    if (index == 2) {
        //Alarm Reporting Data Logic
        MKTextButtonCellModel *cellModel = self.section2List[1];
        cellModel.dataListIndex = dataListIndex;
        self.dataModel.logic = dataListIndex;
        return;
    }
}

#pragma mark - MKTextFieldCellDelegate
/// textField内容发送改变时的回调事件
/// @param index 当前cell所在的index
/// @param value 当前textField的值
- (void)mk_deviceTextCellValueChanged:(NSInteger)index textValue:(NSString *)value {
    if (index == 0) {
        //Continuous Alarm Settings
        //Report Interval
        self.dataModel.continuousInterval = value;
        MKTextFieldCellModel *cellModel = self.section5List[0];
        cellModel.textFieldValue = value;
        return;
    }
    if (index == 1) {
        //Exit By Report Count Settings
        //Max. Report Count
        self.dataModel.exitByReportCount = value;
        MKTextFieldCellModel *cellModel = self.section7List[0];
        cellModel.textFieldValue = value;
        return;
    }
    if (index == 2) {
        //Exit By Report Count Settings
        //Report Interval
        self.dataModel.exitByReportInterval = value;
        MKTextFieldCellModel *cellModel = self.section7List[1];
        cellModel.textFieldValue = value;
        return;
    }
    if (index == 3) {
        //Exit By Alarm Duration Settings
        //Max. Alarm Duration
        self.dataModel.exitByAlarmDuration = value;
        MKTextFieldCellModel *cellModel = self.section9List[0];
        cellModel.textFieldValue = value;
        return;
    }
    if (index == 4) {
        //Exit By Alarm Duration Settings
        //Report Interval
        self.dataModel.exitByAlarmReportInterval = value;
        MKTextFieldCellModel *cellModel = self.section9List[1];
        cellModel.textFieldValue = value;
        return;
    }
}

#pragma mark - mk_textSwitchCellDelegate

/// 开关状态发生改变了
/// @param isOn 当前开关状态
/// @param index 当前cell所在的index
- (void)mk_textSwitchCellStatusChanged:(BOOL)isOn index:(NSInteger)index {
    if (index == 0) {
        //Notify Event On Alarm Start
        self.dataModel.alarmStart = isOn;
        MKTextSwitchCellModel *cellModel = self.section3List[0];
        cellModel.isOn = isOn;
        return;
    }
    if (index == 1) {
        //Notify Event On Alarm End
        self.dataModel.alarmEnd = isOn;
        MKTextSwitchCellModel *cellModel = self.section3List[1];
        cellModel.isOn = isOn;
        return;
    }
}

#pragma mark - MKWBAlarmFunctionCellDelegate
- (void)wb_exitAlarmTypeChanged:(NSInteger)index value:(NSString *)value {
    if (index == 0) {
        //Exit Alarm1
        self.dataModel.exitAlarmTime = value;
        MKWBAlarmFunctionCellModel *cellModel = self.section1List[0];
        cellModel.exitTime = value;
        return;
    }
}

#pragma mark - interface
- (void)readDatasFromDevice {
    [[MKHudManager share] showHUDWithTitle:@"Reading..." inView:self.view isPenetration:NO];
    @weakify(self);
    [self.dataModel readDataWithSucBlock:^{
        @strongify(self);
        [[MKHudManager share] hide];
        [self loadSectionDatas];
    } failedBlock:^(NSError * _Nonnull error) {
        @strongify(self);
        [[MKHudManager share] hide];
        [self.view showCentralToast:error.userInfo[@"errorInfo"]];
    }];
}

- (void)saveDataToDevice {
    [[MKHudManager share] showHUDWithTitle:@"Config..." inView:self.view isPenetration:NO];
    @weakify(self);
    [self.dataModel configDataWithSucBlock:^{
        @strongify(self);
        [[MKHudManager share] hide];
        [self.view showCentralToast:@"Success"];
    } failedBlock:^(NSError * _Nonnull error) {
        @strongify(self);
        [[MKHudManager share] hide];
        [self.view showCentralToast:error.userInfo[@"errorInfo"]];
    }];
}

#pragma mark - loadSections
- (void)loadSectionDatas {
    [self loadSection0Datas];
    [self loadSection1Datas];
    [self loadSection2Datas];
    [self loadSection3Datas];
    [self loadSection4Datas];
    [self loadSection5Datas];
    [self loadSection6Datas];
    [self loadSection7Datas];
    [self loadSection8Datas];
    [self loadSection9Datas];
    
    for (NSInteger i = 0; i < 10; i ++) {
        MKTableSectionLineHeaderModel *headerModel = [[MKTableSectionLineHeaderModel alloc] init];
        [self.headerList addObject:headerModel];
    }
    
    [self.tableView reloadData];
}

- (NSString *)alarmTypeMsg {
    return [NSString stringWithFormat:@"Alarm%@",@(self.alartType + 1)];
}

- (void)loadSection0Datas {
    MKTextButtonCellModel *cellModel = [[MKTextButtonCellModel alloc] init];
    cellModel.index = 0;
    cellModel.msg = [NSString stringWithFormat:@"%@ Trigger Mode",[self alarmTypeMsg]];
    cellModel.dataList = [self triggerModeList];
    cellModel.dataListIndex = self.dataModel.alarmTriggerMode;
    [self.section0List addObject:cellModel];
}

- (void)loadSection1Datas {
    MKWBAlarmFunctionCellModel *cellModel = [[MKWBAlarmFunctionCellModel alloc] init];
    cellModel.index = 0;
    cellModel.msg = [NSString stringWithFormat:@"Exit %@",[self alarmTypeMsg]];
    cellModel.exitTime = self.dataModel.exitAlarmTime;
    [self.section1List addObject:cellModel];
}

- (void)loadSection2Datas {
    MKTextButtonCellModel *cellModel1 = [[MKTextButtonCellModel alloc] init];
    cellModel1.index = 1;
    cellModel1.msg = [NSString stringWithFormat:@"Positioning Strategy Of %@",[self alarmTypeMsg]];
    cellModel1.dataList = @[@"BLE",@"GPS",@"BLE+GPS",@"BLE*GPS"];
    cellModel1.dataListIndex = self.dataModel.alarmStrategy;
    [self.section2List addObject:cellModel1];
    
    MKTextButtonCellModel *cellModel2 = [[MKTextButtonCellModel alloc] init];
    cellModel2.index = 2;
    cellModel2.msg = [NSString stringWithFormat:@"%@ Reporting Data Logic",[self alarmTypeMsg]];
    cellModel2.dataList = @[@"Continuous alarm",@"Exit by report count",@"Exit by alarm duration"];
    cellModel2.buttonLabelFont = MKFont(11.f);
    cellModel2.dataListIndex = self.dataModel.logic;
    [self.section2List addObject:cellModel2];
}

- (void)loadSection3Datas {
    MKTextSwitchCellModel *cellModel1 = [[MKTextSwitchCellModel alloc] init];
    cellModel1.index = 0;
    cellModel1.msg = [NSString stringWithFormat:@"Notify Event On %@ Start",[self alarmTypeMsg]];
    cellModel1.isOn = self.dataModel.alarmStart;
    [self.section3List addObject:cellModel1];
    
    MKTextSwitchCellModel *cellModel2 = [[MKTextSwitchCellModel alloc] init];
    cellModel2.index = 1;
    cellModel2.msg = [NSString stringWithFormat:@"Notify Event On %@ End",[self alarmTypeMsg]];
    cellModel2.isOn = self.dataModel.alarmEnd;
    [self.section3List addObject:cellModel2];
}

- (void)loadSection4Datas {
    MKNormalTextCellModel *cellModel = [[MKNormalTextCellModel alloc] init];
    cellModel.leftMsg = @"Continuous Alarm Settings";
    cellModel.showRightIcon = NO;
    [self.section4List addObject:cellModel];
}

- (void)loadSection5Datas {
    MKTextFieldCellModel *cellModel = [[MKTextFieldCellModel alloc] init];
    cellModel.index = 0;
    cellModel.msg = @"Report Interval";
    cellModel.textPlaceholder = @"10~600";
    cellModel.maxLength = 3;
    cellModel.textFieldType = mk_realNumberOnly;
    cellModel.unit = @"s";
    cellModel.textFieldValue = self.dataModel.continuousInterval;
    [self.section5List addObject:cellModel];
}

- (void)loadSection6Datas {
    MKNormalTextCellModel *cellModel = [[MKNormalTextCellModel alloc] init];
    cellModel.leftMsg = @"Exit By Report Count Settings";
    cellModel.showRightIcon = NO;
    [self.section6List addObject:cellModel];
}

- (void)loadSection7Datas {
    MKTextFieldCellModel *cellModel1 = [[MKTextFieldCellModel alloc] init];
    cellModel1.index = 1;
    cellModel1.msg = @"Max. Report Count";
    cellModel1.textPlaceholder = @"1~255";
    cellModel1.textFieldType = mk_realNumberOnly;
    cellModel1.textFieldValue = self.dataModel.exitByReportCount;
    cellModel1.maxLength = 3;
    cellModel1.unit = @"Times";
    [self.section7List addObject:cellModel1];
    
    MKTextFieldCellModel *cellModel2 = [[MKTextFieldCellModel alloc] init];
    cellModel2.index = 2;
    cellModel2.msg = @"Report Interval";
    cellModel2.textPlaceholder = @"10~600";
    cellModel2.textFieldType = mk_realNumberOnly;
    cellModel2.textFieldValue = self.dataModel.exitByReportInterval;
    cellModel2.maxLength = 3;
    cellModel2.unit = @"s";
    [self.section7List addObject:cellModel2];
}

- (void)loadSection8Datas {
    MKNormalTextCellModel *cellModel = [[MKNormalTextCellModel alloc] init];
    cellModel.leftMsg = @"Exit By Alarm Duration Settings";
    cellModel.showRightIcon = NO;
    [self.section8List addObject:cellModel];
}

- (void)loadSection9Datas {
    MKTextFieldCellModel *cellModel1 = [[MKTextFieldCellModel alloc] init];
    cellModel1.index = 3;
    cellModel1.msg = @"Max. Alarm Duration";
    cellModel1.textPlaceholder = @"10~65535";
    cellModel1.textFieldType = mk_realNumberOnly;
    cellModel1.textFieldValue = self.dataModel.exitByAlarmDuration;
    cellModel1.maxLength = 5;
    cellModel1.unit = @"s";
    [self.section9List addObject:cellModel1];
    
    MKTextFieldCellModel *cellModel2 = [[MKTextFieldCellModel alloc] init];
    cellModel2.index = 4;
    cellModel2.msg = @"Report Interval";
    cellModel2.textPlaceholder = @"10~600";
    cellModel2.textFieldType = mk_realNumberOnly;
    cellModel2.textFieldValue = self.dataModel.exitByAlarmReportInterval;
    cellModel2.maxLength = 3;
    cellModel2.unit = @"s";
    [self.section9List addObject:cellModel2];
}

#pragma mark - UI
- (void)loadSubViews {
    self.defaultTitle = [NSString stringWithFormat:@"%@ Settings",[self alarmTypeMsg]];
    [self.rightButton setImage:LOADICON(@"MKLoRaWAN-WB", @"MKWBAlarmFunctionV107Controller", @"wb_slotSaveIcon@2x.png") forState:UIControlStateNormal];
    [self.view addSubview:self.tableView];
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(0);
        make.right.mas_equalTo(0);
        make.top.equalTo(self.view).offset(kTopBarHeight);
        make.bottom.equalTo(self.view).offset(-kSafeAreaHeight);
    }];
}

#pragma mark - getter
- (MKBaseTableView *)tableView {
    if (!_tableView) {
        _tableView = [[MKBaseTableView alloc] initWithFrame:CGRectZero style:UITableViewStylePlain];
        _tableView.backgroundColor = RGBCOLOR(242, 242, 242);
        _tableView.delegate = self;
        _tableView.dataSource = self;
    }
    return _tableView;
}

- (NSMutableArray *)section0List {
    if (!_section0List) {
        _section0List = [NSMutableArray array];
    }
    return _section0List;
}

- (NSMutableArray *)section1List {
    if (!_section1List) {
        _section1List = [NSMutableArray array];
    }
    return _section1List;
}

- (NSMutableArray *)section2List {
    if (!_section2List) {
        _section2List = [NSMutableArray array];
    }
    return _section2List;
}

- (NSMutableArray *)section3List {
    if (!_section3List) {
        _section3List = [NSMutableArray array];
    }
    return _section3List;
}

- (NSMutableArray *)section4List {
    if (!_section4List) {
        _section4List = [NSMutableArray array];
    }
    return _section4List;
}

- (NSMutableArray *)section5List {
    if (!_section5List) {
        _section5List = [NSMutableArray array];
    }
    return _section5List;
}

- (NSMutableArray *)section6List {
    if (!_section6List) {
        _section6List = [NSMutableArray array];
    }
    return _section6List;
}

- (NSMutableArray *)section7List {
    if (!_section7List) {
        _section7List = [NSMutableArray array];
    }
    return _section7List;
}

- (NSMutableArray *)section8List {
    if (!_section8List) {
        _section8List = [NSMutableArray array];
    }
    return _section8List;
}

- (NSMutableArray *)section9List {
    if (!_section9List) {
        _section9List = [NSMutableArray array];
    }
    return _section9List;
}

- (NSMutableArray *)headerList {
    if (!_headerList) {
        _headerList = [NSMutableArray array];
    }
    return _headerList;
}

- (MKWBAlarmFunctionV107Model *)dataModel {
    if (!_dataModel) {
        _dataModel = [[MKWBAlarmFunctionV107Model alloc] initWithAlarmType:self.alartType];
    }
    return _dataModel;
}

- (NSArray *)triggerModeList {
    return @[@"Single Click",@"Double Clicks",@"Triple Clicks",@"Four Clicks",
             @"Five Clicks",@"Six Clicks",@"Seven Clicks",@"Eight Clicks",
             @"Nine Clicks",@"Ten Clicks",@"Long Press 1s",@"Long Press 2s",
             @"Long Press 3s",@"Long Press 4s",@"Long Press 5s",@"Long Press 6s",
             @"Long Press 7s",@"Long Press 8s",@"Long Press 9s",@"Long Press 10s"];
}

@end
