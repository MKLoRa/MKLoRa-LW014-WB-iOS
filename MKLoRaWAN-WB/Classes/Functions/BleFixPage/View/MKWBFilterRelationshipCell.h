//
//  MKWBFilterRelationshipCell.h
//  MKLoRaWAN-WB_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import <MKBaseModuleLibrary/MKBaseCell.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKWBFilterRelationshipCellModel : NSObject

@property (nonatomic, assign)NSInteger index;

@property (nonatomic, copy)NSString *msg;

@property (nonatomic, assign)NSInteger dataListIndex;

@property (nonatomic, strong)NSArray *dataList;

@end

@protocol MKWBFilterRelationshipCellDelegate <NSObject>

- (void)wb_filterRelationshipChanged:(NSInteger)index dataListIndex:(NSInteger)dataListIndex;

@end

@interface MKWBFilterRelationshipCell : MKBaseCell

@property (nonatomic, strong)MKWBFilterRelationshipCellModel *dataModel;

@property (nonatomic, weak)id <MKWBFilterRelationshipCellDelegate>delegate;

+ (MKWBFilterRelationshipCell *)initCellWithTableView:(UITableView *)tableView;

@end

NS_ASSUME_NONNULL_END
