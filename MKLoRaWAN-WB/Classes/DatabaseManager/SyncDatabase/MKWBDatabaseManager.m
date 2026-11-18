//
//  MKWBDatabaseManager.m
//

#import "MKWBDatabaseManager.h"

@implementation MKWBDatabaseManager

+ (NSString *)databaseName {
    return @"LoRaWANMTDB";
}

+ (NSString *)tableName {
    return @"LoRaWANMTTable";
}

@end
