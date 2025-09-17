//
//  MKWBTimeSegmentedAddCell.h
//  MKLoRaWAN-WB_Example
//
//  Created by aa on 2024/11/21.
//  Copyright © 2024 lovexiaoxia. All rights reserved.
//

#import <MKBaseModuleLibrary/MKBaseCell.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKWBTimeSegmentedAddCellModel : NSObject

@property (nonatomic, copy)NSString *msg;

@end

@protocol MKWBTimeSegmentedAddCellDelegate <NSObject>

- (void)wb_timeSegmentedAddCell_addPressed;

@end

@interface MKWBTimeSegmentedAddCell : MKBaseCell

@property (nonatomic, strong)MKWBTimeSegmentedAddCellModel *dataModel;

@property (nonatomic, weak)id <MKWBTimeSegmentedAddCellDelegate>delegate;

+ (MKWBTimeSegmentedAddCell *)initCellWithTableView:(UITableView *)tableView;

@end

NS_ASSUME_NONNULL_END
