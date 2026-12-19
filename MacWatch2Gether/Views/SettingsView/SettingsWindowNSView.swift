//
//  Copyright © 2024-2026 Steve R. Sun. All rights reserved.
//
//  SettingsWindowNSView.swift
//  MacWatch2Gether
//
//  Created by Steve R. Sun on 2026/12/19.
//

import AppKit

/// `SettingsWindowNSView`是配置`SettingsView`所在窗口的`NSView`.
class SettingsWindowNSView: NSView {
    override func viewDidMoveToWindow() {
        guard let window = self.window
        else {
            return
        }

        /// 隐藏最小化按钮和缩放按钮.
        window.standardWindowButton(.miniaturizeButton)?.isHidden = true
        window.standardWindowButton(.zoomButton)?.isHidden = true

        super.viewDidMoveToWindow()
    }
}
