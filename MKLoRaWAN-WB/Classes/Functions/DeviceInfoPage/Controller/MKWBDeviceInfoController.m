//
//  MKWBDeviceInfoController.m
//  MKLoRaWAN-WB_Example
//
//  Created by aa on 2021/5/27.
//  Copyright © 2021 aadyx2007@163.com. All rights reserved.
//

#import "MKWBDeviceInfoController.h"

#import "MKWBDeviceInfoModel.h"

#import "MKLoRaUpdateController.h"
#import "MKWBUpdateModel.h"
#import "MKWBSelftestController.h"
#import "MKLoRaDebuggerController.h"
#import "MKWBDebuggerModel.h"

@interface MKWBDeviceInfoController ()<UITableViewDelegate>

@end

@interface MKLoRaDeviceInfoController (MKSuperCall)
- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath;
@end

@implementation MKWBDeviceInfoController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKWBDeviceInfoModel alloc] init];
        self.hideBatteryConsumption = YES;
    }
    return self;
}

#pragma mark - UITableViewDelegate
- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    if (indexPath.section == 1 && indexPath.row == 0) {
        //DFU
        MKLoRaUpdateController *vc = [[MKLoRaUpdateController alloc] init];
        MKWBUpdateModel *updateModel = [[MKWBUpdateModel alloc] init];
        vc.protocol = updateModel;
        [self.navigationController pushViewController:vc animated:YES];
        return;
    }
    if (indexPath.section == 6 && indexPath.row == 0) {
        //Debugger Mode
        MKLoRaDebuggerController *vc = [[MKLoRaDebuggerController alloc] init];
        MKWBDebuggerModel *debuggerModel = [[MKWBDebuggerModel alloc] init];
        debuggerModel.macAddress = self.protocol.macAddress;
        vc.protocol = debuggerModel;
        [self.navigationController pushViewController:vc animated:YES];
        return;
    }
    [super tableView:tableView didSelectRowAtIndexPath:indexPath];
}

#pragma mark - event method
- (void)handleTripleTap {
    MKWBSelftestController *vc = [[MKWBSelftestController alloc] init];
    [self.navigationController pushViewController:vc animated:YES];
}

@end
