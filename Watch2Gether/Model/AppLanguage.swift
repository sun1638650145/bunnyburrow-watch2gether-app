//
//  Copyright © 2024-2026 Steve R. Sun. All rights reserved.
//
//  AppLanguage.swift
//  Watch2Gether
//
//  Created by Steve R. Sun on 2026/12/14.
//

import Foundation

/// 支持的应用显示语言.
enum AppLanguage: String, CaseIterable, Identifiable {
    case automatic = "auto"
    case english = "en"
    case simplifiedChinese = "zh-Hans"

    /// 遵循`Identifiable`协议要求.
    var id: Self {
        return self
    }

    /// 支持的应用显示语言的名称.
    var name: LocalizedStringResource {
        switch self {
        case .automatic:
            "Automatic"
        case .english:
            "English"
        case .simplifiedChinese:
            "简体中文"
        }
    }

    /// 支持的应用显示语言对应的标签.
    var tag: String {
        return rawValue
    }
}
