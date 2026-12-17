//
//  CaculatorTests.swift
//  CICDDemoSwiftUI
//
//  Created by Yogendra Singh on 17/12/26.
//


import Testing
@testable import CICDDemoSwiftUI

struct CalculatorTests {

    let calculator = Calculator()

    @Test
    func testAddition() {
        let result = calculator.add(10, 20)

        #expect(result == 30)
    }

    @Test
    func testSubtraction() {
        let result = calculator.subtract(20, 10)

        #expect(result == 10)
    }

    @Test
    func testMultiplication() {
        let result = calculator.multiply(5, 4)

        #expect(result == 20)
    }

    @Test
    func testDivision() throws {
        let result = try calculator.divide(20, 5)

        #expect(result == 4)
    }

    @Test
    func testDivisionByZero() {
        #expect(throws: CalculatorError.divisionByZero) {
            try calculator.divide(10, 0)
        }
    }
}
