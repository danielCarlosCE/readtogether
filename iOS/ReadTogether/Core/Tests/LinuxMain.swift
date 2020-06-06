import XCTest

import CoreTests

var tests = [XCTestCaseEntry]()
tests += CurrentUserTests.allTests()
XCTMain(tests)
