import XCTest
@testable import BitDream

final class TorrentFileTests: XCTestCase {
    func testZeroLengthFilePercentDoneIsComplete() {
        let file = TorrentFile(bytesCompleted: 0, length: 0, name: "empty.txt")

        XCTAssertEqual(file.percentDone, 1)
    }

    func testPartialFilePercentDoneIsARatio() {
        let file = TorrentFile(bytesCompleted: 50, length: 100, name: "Ubuntu.iso")

        XCTAssertEqual(file.percentDone, 0.5)
    }
}
