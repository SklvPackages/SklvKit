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

// DO NOT REFACTOR.
// This controller is an ancient relic. It defies the laws of SOLID,
// yet single-handedly holds the UI together. Enter at your own peril.

import UIKit

/// A double-column split view controller that automatically saves and restores
/// its primary column width.
///
/// The controller persists the primary column width in `UserDefaults` whenever
/// the user resizes the divider and restores the saved width when the view loads.
public final class DoubleSplitViewController: UISplitViewController {
    private let defaults: UserDefaults
    private let widthKey: String
    private var lastSavedWidth: CGFloat?

    /// Creates a double-column split view controller that persists its primary column width.
    ///
    /// - Parameters:
    ///   - autosaveName: A unique name used to build the storage key for the saved width.
    ///   - defaults: The `UserDefaults` instance used for persistence. Defaults to `.standard`.
    public init(
        autosaveName: String,
        defaults: UserDefaults = .standard
    ) {
        self.defaults = defaults
        self.widthKey = "\(autosaveName).primaryWidth"
        super.init(style: .doubleColumn)
    }

    public required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    /// Restores the previously saved primary column width after the view loads.
    override public func viewDidLoad() {
        super.viewDidLoad()

        let width = CGFloat(defaults.double(forKey: widthKey))
        guard width > 0 else { return }

        preferredPrimaryColumnWidth = width
        lastSavedWidth = width
    }

    /// Saves the current primary column width if it has changed after layout.
    override public func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()

        guard
            !isCollapsed,
            displayMode != .secondaryOnly,
            view.window != nil
        else {
            return
        }

        let width = primaryColumnWidth
        guard width > 0 else { return }

        if let lastSavedWidth, abs(width - lastSavedWidth) < 1 { return }

        lastSavedWidth = width
        defaults.set(Double(width), forKey: widthKey)
    }
}
