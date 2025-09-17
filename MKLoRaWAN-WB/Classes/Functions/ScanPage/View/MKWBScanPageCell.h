//
//  MKWBScanPageCell.h
//  MKLoRaWAN-WB_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import <MKBaseModuleLibrary/MKBaseCell.h>

NS_ASSUME_NONNULL_BEGIN

@protocol MKWBScanPageCellDelegate <NSObject>

/// 连接按钮点击事件
/// @param index 当前cell的row
- (void)wb_scanCellConnectButtonPressed:(NSInteger)index;

@end

@class MKWBScanPageModel;
@interface MKWBScanPageCell : MKBaseCell

@property (nonatomic, strong)MKWBScanPageModel *dataModel;

@property (nonatomic, weak)id <MKWBScanPageCellDelegate>delegate;

+ (MKWBScanPageCell *)initCellWithTableView:(UITableView *)tableView;

@end

NS_ASSUME_NONNULL_END
