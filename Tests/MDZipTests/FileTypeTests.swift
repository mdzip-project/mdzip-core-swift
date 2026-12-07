import XCTest
@testable import MDZip
#if canImport(UniformTypeIdentifiers)
import UniformTypeIdentifiers
#endif

/// The format's names (spec Section 10) and the Apple type identifier.
final class FileTypeTests: XCTestCase {
    func testNames() {
        XCTAssertEqual(MDZipFileType.fileExtension, "mdz")
        XCTAssertEqual(MDZipFileType.mimeType, "application/vnd.mdzip")
        XCTAssertEqual(MDZipFileType.typeIdentifier, "org.mdzip.mdz")
    }

    #if canImport(UniformTypeIdentifiers)
    func testUTType() {
        XCTAssertEqual(UTType.mdzip.identifier, "org.mdzip.mdz")
    }
    #endif
}
