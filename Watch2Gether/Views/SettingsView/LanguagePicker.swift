//
//  Copyright © 2024-2026 Steve R. Sun. All rights reserved.
//
//  LanguagePicker.swift
//  Watch2Gether
//
//  Created by Steve R. Sun on 2026/12/11.
//

import SwiftUI

/// `LanguagePicker`是用于语言选择的视图, 允许用户选择应用显示的语言.
struct LanguagePicker: View {
    /// 应用当前选择的语言.
    @State private var appLanguage: String = "auto"

    /// 支持的应用语言名称和对应的标签.
    private let languages: [(name: LocalizedStringResource, tag: String)] = [
        ("Automatic", "auto"),
        ("English", "en"),
        ("简体中文", "zh-Hans")
    ]

    var body: some View {
        Picker("Language", selection: $appLanguage, content: {
            ForEach(languages, id: \.tag, content: { language in
                Text(language.name)
                    .tag(language.tag)
            })
        })
    }
}

#Preview {
    List {
        LanguagePicker()
    }
}
