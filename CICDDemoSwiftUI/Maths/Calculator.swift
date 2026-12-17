//
//  Calculator.swift
//  CICDDemoSwiftUI
//
//  Created by Yogendra Singh on 17/12/26.
//


import Foundation

enum CalculatorError: Error {
    case divisionByZero
}

final class Calculator {

    func add(_ a: Double, _ b: Double) -> Double {
        return a + b
    }

    func subtract(_ a: Double, _ b: Double) -> Double {
        return a - b
    }

    func multiply(_ a: Double, _ b: Double) -> Double {
        return a * b
    }

    func divide(_ a: Double, _ b: Double) throws -> Double {
        guard b != 0 else {
            throw CalculatorError.divisionByZero
        }

        return a / b
    }
}
