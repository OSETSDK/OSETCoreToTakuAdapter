//
//  OSETCustomInitAdapter.m
//  OSETATADemo
//
//  Created by Shens on 25/11/2025.
//

#import "OSETCustomInitAdapter.h"

@implementation OSETCustomInitAdapter

/// Init Ad SDK
/// - Parameter adInitArgument: server info
- (void)initWithInitArgument:(ATAdInitArgument *)adInitArgument {
   dispatch_async(dispatch_get_main_queue(), ^{
       //Get dashboard setting params in serverContentDic
       NSString * appId = adInitArgument.serverContentDic[@"app_id"];
       if(appId && appId.length == 16){
           [OSETManager openDebugLog];
           [OSETManager configure:adInitArgument.serverContentDic[@"app_id"]];
           [self notificationNetworkInitSuccess];
       }else{
           NSError *error = [NSError errorWithDomain:@"DemoCustomInitAdapter init fail" code:-1 userInfo:@{}];
           [self notificationNetworkInitFail:error];
       }
   });
}

#pragma mark - version
/// 聚合 SDK 通过类方法读取当前 Core 版本。
+ (nullable NSString *)sdkVersion {
   return [OSETManager version];
}

/// 返回与当前 Pod 一致的适配器版本。
+ (nullable NSString *)adapterVersion {
   return @"7.0.3.4";
}

/// 保留使用实例方法获取版本的接入方式。
- (nullable NSString *)sdkVersion {
   return [OSETCustomInitAdapter sdkVersion];
}

- (nullable NSString *)adapterVersion {
   return [OSETCustomInitAdapter adapterVersion];
}
@end
