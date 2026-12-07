@import CloudXAdMobMediator;
@import CloudXAdMobMediatorPackage;
@import XCTest;

@interface CloudXAdMobMediatorObjCTests : XCTestCase
@end

@implementation CloudXAdMobMediatorObjCTests

- (void)testMediatorIsLinkedAndRegistered {
    XCTAssertEqualObjects(CLXAdMobMediatorVersion, @"13.13.0.0");
    XCTAssertNotNil(NSClassFromString(@"CLXAdMobMediatorMetadataProvider"));
}

@end
