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
    @Environment(AppSettings.self) var appSettings

    /// 应用显示语言对应的标签绑定.
    private var languageTagBinding: Binding<String> {
        Binding<String>(
            get: { appSettings.languageTag },
            set: { appSettings.languageTag = $0 }
        )
    }

    var body: some View {
        Picker("Language", selection: languageTagBinding, content: {
            ForEach(AppLanguage.allCases, content: { language in
                Text(language.name)
                    .tag(language.tag)
            })
        })
    }
}

#Preview {
    let appSettings = AppSettings()

    List {
        LanguagePicker()
            .environment(appSettings)
    }
}
