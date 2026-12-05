import Flutter
import MLKitTextRecognitionJapanese
import UIKit
import XCTest

class RunnerTests: XCTestCase {

  // The plugin falls back to Latin-only OCR without an error when this class is not linked.
  func testJapaneseTextRecognitionModelIsLinked() {
    XCTAssertNotNil(NSClassFromString("MLKJapaneseTextRecognizerOptions"))
  }

  // SwiftPM links only the code; ML Kit throws "Invalid model path." when the model bundle is not copied into the app.
  func testOcrModelBundlesAreInTheApp() {
    XCTAssertNotNil(Bundle.main.url(forResource: "JapaneseOCRResources", withExtension: "bundle"))
    XCTAssertNotNil(Bundle.main.url(forResource: "LatinOCRResources", withExtension: "bundle"))
  }

  func testJapaneseRecognizerCanBeCreated() {
    XCTAssertNotNil(TextRecognizer.textRecognizer(options: JapaneseTextRecognizerOptions()))
  }

}
