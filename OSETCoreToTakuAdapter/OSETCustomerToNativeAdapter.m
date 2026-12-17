//
//  OSETCustomerToNativeAdapter.m
//  YhsADSProject
//
//  Created by Shens on 20/3/2025.
//

#import "OSETCustomerToNativeAdapter.h"
#import "OSETNativeCustomEvent.h"
#import "OSETNativeCustomRenderer.h"


@interface OSETCustomerToNativeAdapter ()<OSETNativeAdDelegate>

@property (nonatomic, strong) OSETNativeCustomEvent *customEvent;
@property (nonatomic, strong) OSETNativeAd *nativeAd;
@property (nonatomic, strong) OSETNativeDataAd *nativeDataAd;

@end


@implementation OSETCustomerToNativeAdapter

#pragma mark - init
/// 按配置值选择渲染方式，未配置或类型无效时默认自渲染。
- (void)loadADWithArgument:(ATAdMediationArgument *)argument {
   
    dispatch_async(dispatch_get_main_queue(), ^{
        CGSize size;
        if ([argument.localInfoDic[kATExtraInfoNativeAdSizeKey] respondsToSelector:@selector(CGSizeValue)]) {
            size = [argument.localInfoDic[kATExtraInfoNativeAdSizeKey] CGSizeValue];
        }
        UIViewController *rootVC = argument.viewController;
        if (rootVC == nil) {
            rootVC = [ATGeneralManage getCurrentViewControllerWithWindow:nil];
        }
        id value = argument.serverContentDic[@"isExpressAd"];
        BOOL isExpressAd = ([value isKindOfClass:NSNumber.class] || [value isKindOfClass:NSString.class]) && [value boolValue];
        if (isExpressAd) {
            self.nativeAd = [[OSETNativeAd alloc]initWithSlotId:argument.serverContentDic[@"unit_id"] size:size rootViewController:rootVC];
            self.nativeAd.delegate = self.customEvent;
            [self.nativeAd loadAdData];
        }else{
            self.nativeDataAd = [[OSETNativeDataAd alloc]initWithSlotId:argument.serverContentDic[@"unit_id"] size:size rootViewController:rootVC];
            self.nativeDataAd.delegate = self.customEvent;
            [self.nativeDataAd loadAdData];
        }

    });
}

#pragma mark - C2S Win Loss
- (void)didReceiveBidResult:(ATBidWinLossResult *)result {
    if (result.bidResultType == ATBidWinLossResultTypeWin) {
        [self sendWin:result];
        return;
    }
    
    [self sendLoss:result];
}

- (void)sendWin:(ATBidWinLossResult *)result {
//    NSMutableDictionary *infoDict = [DemoCustomBaseAdapter getWinInfoResult:result];
    
//    NSString *priceStr = [self.nativeExpressAd mediaExt][@"ecpm"];
//    [infoDict AT_setDictValue:priceStr key:kMSAdMediaWinPrice];
//    [self.nativeExpressAd sendWinNotificationWithInfo:infoDict];
}

- (void)sendLoss:(ATBidWinLossResult *)result {
//    NSMutableDictionary *infoDic = [DemoCustomBaseAdapter getLossInfoResult:result];
//    [self.nativeExpressAd sendLossNotificationWithInfo:infoDic];
}
 
#pragma mark - lazy
- (OSETNativeCustomEvent *)customEvent{
    if (_customEvent == nil) {
        _customEvent = [[OSETNativeCustomEvent alloc] init];
        _customEvent.adStatusBridge = self.adStatusBridge;
    }
    return _customEvent;
}



@end
