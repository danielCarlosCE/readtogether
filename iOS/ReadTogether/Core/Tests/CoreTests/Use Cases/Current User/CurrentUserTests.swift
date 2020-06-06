@testable import Core
import XCTest
import Domain
import Persistence

final class CurrentUserTests: XCTestCase {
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

    func test_currentUser_withoutStoredUser_returnsNils() {
        //given
        let repo = env.userRepository as! MockUserRepository
        repo.fetchResult = .success(nil)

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
            XCTAssertNil(user, "Shouldn't return user when repository returns nil")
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

    func test_currentUser_withRepositoryFailing_returnsFailure() {
        //given
        let repo = env.userRepository as! MockUserRepository
        repo.fetchResult = .failure(PersistenceError.general)

        //when
        var result: Result<AuthenticatedUser?, PersistenceError>?
        let sut = core.useCases.currentUserUseCase()
        sut.currentUser {
            result = $0
        }

        //then
        XCTAssertNotNil(result)
        switch result! {
        case .success:
            XCTFail("Shouldn't return success when repository resturn error")
        case .failure(let error):
            XCTAssert(error == PersistenceError.general)
        }

    }

    private var fakeUser: AuthenticatedUser { AuthenticatedUser() }

    static var allTests = [
        ("test_currentUser_withStoredUserAndToken_returnsSuccess", test_currentUser_withStoredUserAndToken_returnsUser),
        ("test_currentUser_withoutStoredUser_returnsNils", test_currentUser_withoutStoredUser_returnsNils),
        ("test_currentUser_withStoredUserWithoutToken_returnsNil", test_currentUser_withStoredUserWithoutToken_returnsNil),
        ("test_currentUser_withUserRepoFailing_returnsFailure", test_currentUser_withRepositoryFailing_returnsFailure),
    ]
}


