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

    func testZeroLengthFileProgressLabelIsComplete() {
        let file = TorrentFile(bytesCompleted: 0, length: 0, name: "empty.txt")
        let row = makeFileRow(file: file, percentDone: file.percentDone)

        XCTAssertEqual(row.progressDisplay, "100%")
    }

    func testNonFiniteFileProgressLabelDoesNotTrap() {
        let file = TorrentFile(bytesCompleted: 0, length: 1, name: "notes.txt")
        let row = makeFileRow(file: file, percentDone: .nan)

        XCTAssertEqual(row.progressDisplay, "0%")
    }

    private func makeFileRow(file: TorrentFile, percentDone: Double) -> TorrentFileRow {
        TorrentFileRow(
            file: file,
            stats: TorrentFileStats(bytesCompleted: file.bytesCompleted, wanted: true, priority: 0),
            percentDone: percentDone,
            priority: 0,
            wanted: true,
            displayName: file.name,
            fileIndex: 0
        )
    }
}
