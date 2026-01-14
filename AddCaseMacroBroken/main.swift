//
//  main.swift
//  MacroTester
//
//  Created by Nathan Molby on 1/14/26.
//

import AddCaseMacro
import Foundation

@AddCase
enum TestEnum {
    case one
}

let myEnum = getEnum()

switch myEnum {
case .one:
    print("test")
}


