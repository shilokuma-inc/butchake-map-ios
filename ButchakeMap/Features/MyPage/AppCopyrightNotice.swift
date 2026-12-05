//
//  AppCopyrightNotice.swift
//  ButchakeMap
//

import SwiftUI

/// このアプリの著作権表示と、無断で複製・改変・再配布できないことの説明（設定の footer と書体のライセンスの先頭で使う）
///
/// B-2: © の行は英字と数字なので、きっぷの書体（DotGothic16）で出す。説明は本文の書体で、補足の文字色にする
struct AppCopyrightNotice: View {
    /// 著作権表示（AppCopyright.notice か AppCopyright.allRightsReserved）。訳さない
    let text: String

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(verbatim: text)
                .font(.b2Ticket(size: 13, relativeTo: .footnote))
                .foregroundStyle(Color.textPrimary)
            Text(AppCopyright.explanation)
                .font(.b2Text(size: 12, relativeTo: .caption))
                .foregroundStyle(Color.textSecondary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        // 読み上げでは、表示と説明を 1 つの要素として続けて読む
        .accessibilityElement(children: .combine)
    }
}

#Preview {
    List {
        Section {
            AppCopyrightNotice(text: AppCopyright.allRightsReserved)
        }
        .listRowBackground(Color.surface)
    }
    .scrollContentBackground(.hidden)
    .background(Color.paper)
}
