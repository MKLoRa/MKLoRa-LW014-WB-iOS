//
//  MKWBDebuggerCell.h
//  MKLoRaWAN-WB_Example
//
//  Created by aa on 2021/12/29.
//  Copyright © 2021 aadyx2007@163.com. All rights reserved.
//

#import <MKBaseModuleLibrary/MKBaseCell.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKWBDebuggerCellModel : NSObject

@property (nonatomic, assign)NSInteger index;

@property (nonatomic, copy)NSString *timeMsg;

@property (nonatomic, assign)BOOL selected;

@property (nonatomic, copy)NSString *logInfo;

@end

@protocol MKWBDebuggerCellDelegate <NSObject>

- (void)wb_debuggerCellSelectedChanged:(NSInteger)index selected:(BOOL)selected;

@end

@interface MKWBDebuggerCell : MKBaseCell

@property (nonatomic, strong)MKWBDebuggerCellModel *dataModel;

@property (nonatomic, weak)id <MKWBDebuggerCellDelegate>delegate;

+ (MKWBDebuggerCell *)initCellWithTableView:(UITableView *)tableView;

@end

NS_ASSUME_NONNULL_END
