import XCTest
import SwiftTreeSitter
import TreeSitterMulleObjc

final class TreeSitterMulleObjcTests: XCTestCase {
    func testCanLoadGrammar() throws {
        let parser = Parser()
        let language = Language(language: tree_sitter_mulle_objc())
        XCTAssertNoThrow(try parser.setLanguage(language),
                         "Error loading Objective-C grammar")
    }
}
