import Foundation

/// The names systems use for the `.mdz` format (spec Section 10).
public enum MDZipFileType {
    /// The file extension, without the dot.
    public static let fileExtension = "mdz"
    /// The media type. Provisional: not yet registered with IANA (Section 10).
    public static let mimeType = "application/vnd.mdzip"
    /// The Apple Uniform Type Identifier every MDZip app shares
    /// (https://github.com/mdzip-project/mdzip-spec/issues/24).
    public static let typeIdentifier = "org.mdzip.mdz"
}

#if canImport(UniformTypeIdentifiers)
import UniformTypeIdentifiers

extension UTType {
    /// An MDZip document, `org.mdzip.mdz`.
    ///
    /// Use it in `fileImporter`, `fileExporter`, `DocumentGroup` or
    /// `UIDocumentPickerViewController`. Your app must also declare the type in
    /// its Info.plist, under `UTImportedTypeDeclarations`, with the `mdz`
    /// extension and the `application/vnd.mdzip` MIME type; see
    /// https://mdzip.org/docs/integrate.html#declare-the-file-type-on-apple-platforms.
    /// Without that declaration the system can't match `.mdz` files to it.
    public static let mdzip = UTType(importedAs: MDZipFileType.typeIdentifier, conformingTo: .zip)
}
#endif
