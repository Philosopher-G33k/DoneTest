//
//  DoneTestTests.swift
//  DoneTest
//
//  Created by Ishan Malviya on 20/04/26.
//

import Testing
@testable import DoneTest

struct DoneTestTests {

    @Test func formFieldEnumHasSevenCases() {
        #expect(FormField.allCases.count == 7)
    }

}
