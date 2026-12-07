import CloudXAdMobMediator
import CloudXAdMobMediatorPackage
import XCTest

final class CloudXAdMobMediatorSwiftTests: XCTestCase {
    func testMediatorIsLinkedAndRegistered() {
        XCTAssertEqual(CLXAdMobMediatorVersion, "13.13.0.0")
        XCTAssertNotNil(NSClassFromString("CLXAdMobMediatorMetadataProvider"))
    }
}
