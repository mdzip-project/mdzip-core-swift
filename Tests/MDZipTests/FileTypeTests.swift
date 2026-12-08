import XCTest
@testable import MDZip
#if canImport(UniformTypeIdentifiers)
import UniformTypeIdentifiers
#endif

/// The format's names (spec Section 10) and the Apple type identifier.
final class FileTypeTests: XCTestCase {
    func testNames() {
        XCTAssertEqual(MDZipFileType.fileExtension, "mdz")
        XCTAssertEqual(MDZipFileType.mimeType, "application/vnd.mdzip+zip")
        XCTAssertEqual(MDZipFileType.mimeTypeAliases, ["application/vnd.mdzip"])
        XCTAssertEqual(MDZipFileType.typeIdentifier, "org.mdzip.mdz")
    }

    func testIsMIMEType() {
        for yes in ["application/vnd.mdzip+zip", "application/vnd.mdzip", "Application/VND.MDZip+ZIP",
                    " application/vnd.mdzip+zip ; charset=binary", "application/vnd.mdzip;x=1"] {
            XCTAssertTrue(MDZipFileType.isMIMEType(yes), yes)
        }
        for no in ["application/zip", "application/vnd.mdzip+json", "application/vnd.mdzipx", "", "text/markdown"] {
            XCTAssertFalse(MDZipFileType.isMIMEType(no), no)
        }
    }

    #if canImport(UniformTypeIdentifiers)
    func testUTType() {
        XCTAssertEqual(UTType.mdzip.identifier, "org.mdzip.mdz")
    }
    #endif
}
