//
//  MKWBTimingModeAddCell.h
//  MKLoRaWAN-WB_Example
//
//  Created by aa on 2021/5/25.
//  Copyright © 2021 aadyx2007@163.com. All rights reserved.
//

#import <MKBaseModuleLibrary/MKBaseCell.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKWBTimingModeAddCellModel : NSObject

@property (nonatomic, copy)NSString *msg;

@end

@protocol MKWBTimingModeAddCellDelegate <NSObject>

- (void)wb_addButtonPressed;

@end

@interface MKWBTimingModeAddCell : MKBaseCell

@property (nonatomic, strong)MKWBTimingModeAddCellModel *dataModel;

@property (nonatomic, weak)id <MKWBTimingModeAddCellDelegate>delegate;

+ (MKWBTimingModeAddCell *)initCellWithTableView:(UITableView *)tableView;

@end

NS_ASSUME_NONNULL_END
