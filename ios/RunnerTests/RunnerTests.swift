import Flutter
import UIKit
import XCTest

class RunnerTests: XCTestCase {

  // The plugin falls back to Latin-only OCR without an error when this class is not linked.
  func testJapaneseTextRecognitionModelIsLinked() {
    XCTAssertNotNil(NSClassFromString("MLKJapaneseTextRecognizerOptions"))
  }

}
