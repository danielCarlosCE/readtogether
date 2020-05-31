//
//  PersistanceTests.swift
//  PersistanceTests
//
//  Created by Daniel Carlos Souza Carvalho on 5/31/20.
//  Copyright © 2020 danielcarlosce. All rights reserved.
//

import XCTest
@testable import ReadTogether

class PersistanceTests: XCTestCase {

    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.
    }

    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
    }

    func testExample() throws {
        let sut = ReadRepository()
        let exp = expectation(description: "repository completion")
        sut.persist(reads: [Read(book: Book(title: "Secrets of Unit Testing"))]) { result in
            exp.fulfill()
        }
        waitForExpectations(timeout: 1)
    }

    func testPerformanceExample() throws {
        // This is an example of a performance test case.
        measure {
            // Put the code you want to measure the time of here.
        }
    }

}
