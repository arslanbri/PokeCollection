import XCTest

class PokedeckUITests: XCTestCase {

    override func setUpWithError() throws {
        continueAfterFailure = false
        XCUIApplication().launch()
    }
    
    override func tearDownWithError() throws {
    }

    func testExample() throws {
        let app = XCUIApplication()
        app.launch()
    }

    func testLaunchPerformance() throws {
        if #available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 7.0, *) {
            measure(metrics: [XCTApplicationLaunchMetric()]) {
                XCUIApplication().launch()
            }
        }
    }
    
    func testAsynchronousDataLoading() throws {
        let app = XCUIApplication()
        app.launch()
        
        let searchTab = app.tabBars.buttons["Search"]
        XCTAssertTrue(searchTab.exists, "The 'Search' tab should exist.")
        searchTab.tap()
        
        let collectionView = app.collectionViews["PokemonCollectionView"]
        XCTAssertTrue(collectionView.waitForExistence(timeout: 5), "The 'PokemonCollectionView' should exist.")

        let firstCell = collectionView.cells["PokemonCollectionViewCell_0"]
        XCTAssertTrue(firstCell.waitForExistence(timeout: 5), "The first collection view cell should exist.")
        firstCell.tap()

        let dataLoadedExpectation = expectation(description: "Data loads successfully")
        let pokemonNameLabel = app.staticTexts["PokemonNameLabel"]
        if pokemonNameLabel.waitForExistence(timeout: 10) {
            dataLoadedExpectation.fulfill()
        }
        wait(for: [dataLoadedExpectation], timeout: 15.0)
        XCTAssertTrue(pokemonNameLabel.exists, "The Pokémon name label should exist after data is loaded.")
    }
}
