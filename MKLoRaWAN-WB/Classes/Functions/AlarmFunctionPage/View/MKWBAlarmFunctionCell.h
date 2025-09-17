//
//  MKWBAlarmFunctionCell.h
//  MKLoRaWAN-WB_Example
//
//  Created by aa on 2023/7/1.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import <MKBaseModuleLibrary/MKBaseCell.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKWBAlarmFunctionCellModel : NSObject

@property (nonatomic, assign)NSInteger index;

@property (nonatomic, copy)NSString *msg;

@property (nonatomic, copy)NSString *exitTime;

@end

@protocol MKWBAlarmFunctionCellDelegate <NSObject>

- (void)wb_exitAlarmTypeChanged:(NSInteger)index value:(NSString *)value;

@end

@interface MKWBAlarmFunctionCell : MKBaseCell

@property (nonatomic, strong)MKWBAlarmFunctionCellModel *dataModel;

@property (nonatomic, weak)id <MKWBAlarmFunctionCellDelegate>delegate;

+ (MKWBAlarmFunctionCell *)initCellWithTableView:(UITableView *)tableView;

@end

NS_ASSUME_NONNULL_END
