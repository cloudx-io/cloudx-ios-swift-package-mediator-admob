#import <CloudXAdMobMediator/CloudXAdMobMediator.h>

@interface CloudXAdMobMediatorPackageLoader : NSObject
@end

@implementation CloudXAdMobMediatorPackageLoader

+ (void)load {
    CloudXAdMobMediatorRegister();
}

@end
