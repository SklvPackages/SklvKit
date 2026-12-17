//
//  Copyright (c) 2026 Andrew Sokolov
//
//  Permission is hereby granted, free of charge, to any person obtaining a copy
//  of this software and associated documentation files (the "Software"), to deal
//  in the Software without restriction, including without limitation the rights
//  to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
//  copies of the Software, and to permit persons to whom the Software is
//  furnished to do so, subject to the following conditions:
//
//  The above copyright notice and this permission notice shall be included in all
//  copies or substantial portions of the Software.
//
//  THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
//  IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
//  FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
//  AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
//  LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
//  OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
//  SOFTWARE.

/// A type that can update its visual layout using a strongly typed layout model.
@MainActor
public protocol Layoutable: AnyObject {
    /// The type representing the layout geometry for the conforming object.
    associatedtype Layout

    /// Updates the receiver using the provided layout.
    ///
    /// - Parameter newLayout: The precomputed layout to apply.
    func update(layout newLayout: Layout)

    /// Attempts to cast a type-erased layout value to `Layout` and apply it.
    ///
    /// - Parameter layout: A type-erased layout value. If the type does not match
    ///   `Layout`, the call is ignored.
    func apply(layout: Any)
}

public extension Layoutable {
    func apply(layout: Any) {
        guard let typedLayout = layout as? Layout else { return }
        update(layout: typedLayout)
    }
}

/// A wrapper type that exposes its underlying concrete layout in a type-erased form.
public protocol LayoutContainer {
    /// The underlying layout value, or `nil` if the container holds no layout data.
    var unwrappedLayout: Any? { get }
}
