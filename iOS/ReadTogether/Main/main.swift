//
//  main.swift
//  ReadTogether
//
//  Created by Daniel Carlos Souza Carvalho on 5/31/20.
//  Copyright © 2020 danielcarlosce. All rights reserved.
//

import UIKit

let isRunningTests = NSClassFromString("XCTestCase") != nil
let appDelegate = isRunningTests ? nil : NSStringFromClass(AppDelegate.self)

UIApplicationMain(CommandLine.argc, CommandLine.unsafeArgv, nil, appDelegate)
