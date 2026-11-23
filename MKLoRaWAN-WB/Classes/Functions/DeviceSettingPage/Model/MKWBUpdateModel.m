#import "MKWBUpdateModel.h"

#import "MKWBCentralManager.h"

@implementation MKWBUpdateModel

- (BOOL)mk_lora_update_useDFUWapper {
    return NO;
}

- (CBPeripheral *)mk_lora_update_peripheral {
    return [MKWBCentralManager shared].peripheral;
}

- (NSString *)mk_lora_update_startDfuNotificationName {
    return @"mk_wb_startDfuProcessNotification";
}

- (void)mk_lora_update_centralManagerDealloc {
    [MKWBCentralManager sharedDealloc];
}

- (void)mk_lora_update_cleanUpAfterUpdate {
    [MKWBCentralManager sharedDealloc];
    [[NSNotificationCenter defaultCenter] postNotificationName:@"mk_wb_centralDeallocNotification" object:nil];
}

@end
