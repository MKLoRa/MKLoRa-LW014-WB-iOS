//
//  MKWBFilterByRawDataProtocol.h
//  MKLoRaWAN-WB
//
//  Created by aa on 2026/11/13.
//

#import "MKFilterByRawDataProtocol.h"

NS_ASSUME_NONNULL_BEGIN

/// WB 模块 FilterByRawData 页面 Protocol，继承基础库 MKFilterByRawDataProtocol。
/// WB 硬件特有的扩展可以在这里追加。
@protocol MKWBFilterByRawDataProtocol <MKFilterByRawDataProtocol>

@end

NS_ASSUME_NONNULL_END
