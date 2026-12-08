import Foundation

/// The names systems use for the `.mdz` format (spec Section 10).
public enum MDZipFileType {
    /// The file extension, without the dot.
    public static let fileExtension = "mdz"
    /// The media type. IANA registration in the vendor tree is in progress (Section 10).
    public static let mimeType = "application/vnd.mdzip+zip"
    /// Other names for the media type: `application/vnd.mdzip`, used before spec 1.2.2.
    /// Accept these too when reading; send `mimeType` when writing.
    public static let mimeTypeAliases = ["application/vnd.mdzip"]
    /// The Apple Uniform Type Identifier every MDZip app shares (spec Sections 10 and 16.7).
    public static let typeIdentifier = "org.mdzip.mdz"

    /// Whether a media type names an MDZip file: `mimeType` or one of its aliases,
    /// compared ASCII case-insensitively and ignoring parameters such as `; charset=...`.
    public static func isMIMEType(_ value: String) -> Bool {
        let essence = value.split(separator: ";", maxSplits: 1, omittingEmptySubsequences: false)
            .first.map(String.init) ?? ""
        let name = essence.trimmingCharacters(in: .whitespaces).lowercased()
        return name == mimeType || mimeTypeAliases.contains(name)
    }
}

#if canImport(UniformTypeIdentifiers)
import UniformTypeIdentifiers

extension UTType {
    /// An MDZip document, `org.mdzip.mdz`.
    ///
    /// Use it in `fileImporter`, `fileExporter`, `DocumentGroup` or
    /// `UIDocumentPickerViewController`. Your app must also declare the type in
    /// its Info.plist, under `UTImportedTypeDeclarations`, with the `mdz`
    /// extension and the MIME types `application/vnd.mdzip+zip` and
    /// `application/vnd.mdzip`; see spec Section 16.7 or
    /// https://mdzip.org/docs/integrate.html#declare-the-file-type-on-apple-platforms.
    /// Without that declaration the system can't match `.mdz` files to it.
    public static let mdzip = UTType(importedAs: MDZipFileType.typeIdentifier, conformingTo: .zip)
}
#endif
