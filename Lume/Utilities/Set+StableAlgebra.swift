//
//  Set+StableAlgebra.swift
//  Lume
//
//  Swift 6.3.3 can emit invalid ownership SIL for the optimized generic Set
//  algebra implementations. Keep the equivalent element-wise operations local
//  until the fixed Swift toolchain is available.
//

nonisolated extension Set {
    mutating func insertAll<Elements: Sequence>(_ elements: Elements) where Elements.Element == Element {
        for element in elements {
            insert(element)
        }
    }

    func addingAll<Elements: Sequence>(_ elements: Elements) -> Set where Elements.Element == Element {
        var result = self
        result.insertAll(elements)
        return result
    }

    mutating func removeAll<Elements: Sequence>(_ elements: Elements) where Elements.Element == Element {
        for element in elements {
            remove(element)
        }
    }
}
