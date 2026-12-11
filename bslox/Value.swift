//
//  Value.swift
//  bslox
//
//  Created by Ahmad Alhashemi on 2018-04-06.
//  Copyright © 2018 Ahmad Alhashemi. All rights reserved.
//

enum Value: CustomStringConvertible, Equatable {
    case bool(Bool)
    case `nil`
    case number(Double)
    case string(String)
    case function(Function)
    
    var description: String {
        switch self {
        case let .bool(b): return b.description
        case .nil: return "nil"
        case let .number(n): return String(format: "%g", n)
        case let .string(s): return s
        case let .function(f): return "<fn \(f.name)>"
        }
    }
    
    var isFalsey: Bool {
        switch self {
        case .nil: return true
        case .bool(false): return true
        default: return false
        }
    }
}

final class Function: Equatable {
    static func == (lhs: Function, rhs: Function) -> Bool {
        lhs === rhs
    }
    
    let arity: Int
    var chunk: Chunk
    let name: String
    
    init(_ name: String, arity: Int) {
        self.arity = arity
        self.chunk = Chunk()
        self.name = name
    }
}
