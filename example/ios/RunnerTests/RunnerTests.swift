import Flutter
@testable import app_links
import XCTest

final class RunnerTests: XCTestCase {
  func testInitialLinkIsNilBeforeAnyUrlCallback() {
    let plugin = AppLinksPlugin()
    let call = FlutterMethodCall(methodName: "getInitialLink", arguments: [])
    let resultExpectation = expectation(description: "result block must be called.")

    plugin.handle(call) { result in
      XCTAssertNil(result)
      resultExpectation.fulfill()
    }

    waitForExpectations(timeout: 1)
  }
}
