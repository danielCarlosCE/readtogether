@testable import Core
import XCTest
import Domain
import Persistence

final class CoreTests: XCTestCase {
    var env: Core.Environment!
    var core: Core!

    override func setUp() {
        super.setUp()

        continueAfterFailure = false

        env = Core.Environment.mock
        core = Core(environment: env)
    }

    func test_currentUser_withStoredUserAndToken_returnsUser() {
        //given
        let repo = env.userRepository as! MockUserRepository
        repo.fetchResult = .success(fakeUser)
        let store = env.encryptedStore as! MockEncryptedStore
        store.token = "fake-token"

        //when
        var result: Result<AuthenticatedUser?, PersistenceError>?
        let sut = core.useCases.currentUserUseCase()
        sut.currentUser {
            result = $0
        }

        //then
        XCTAssertNotNil(result)
        switch result! {
        case let .success(user):
            XCTAssertNotNil(user)
        case .failure(let error):
            XCTFail(error.localizedDescription)
        }
    }

    func test_currentUser_withStoredUserWithoutToken_returnsNil() {
        //given
        let repo = env.userRepository as! MockUserRepository
        repo.fetchResult = .success(fakeUser)

        //when
        var result: Result<AuthenticatedUser?, PersistenceError>?
        let sut = core.useCases.currentUserUseCase()
        sut.currentUser {
            result = $0
        }

        //then
        XCTAssertNotNil(result)
        switch result! {
        case let .success(user):
            XCTAssertNil(user, "Shouldn't return user when there's no token stored")
        case .failure(let error):
            XCTFail(error.localizedDescription)
        }
    }


    private var fakeUser: AuthenticatedUser { AuthenticatedUser() }

    static var allTests = [
        ("test_currentUser_withStoredUserAndToken_returnsSuccess", test_currentUser_withStoredUserAndToken_returnsUser),
        ("test_currentUser_withStoredUserWithoutToken_returnsNil", test_currentUser_withStoredUserWithoutToken_returnsNil),
    ]
}


