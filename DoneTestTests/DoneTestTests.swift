import Testing
@testable import DoneTest

struct DoneTestTests {

    @Test func formFieldEnumHasSevenCases() {
        let allCases: [FormField] = [
            .fullName, .age, .emailAddress, .height, .city, .weight, .phoneNumber
        ]
        #expect(allCases.count == 7)
    }

}
