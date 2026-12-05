//
//  AppCopyright.swift
//  ButchakeMap
//

import Foundation

/// このアプリの著作権表示（設定の「このアプリについて」と、書体のライセンスの画面の先頭に出す）
///
/// 年と名義はリポジトリの `LICENSE` の 1 行目と同じにする。App Store の著作権表示
/// （`AppStore/metadata/shared.json` の `copyright`）を設定するときも、これと同じ文字にする
enum AppCopyright {
    /// 著作権表示（© と権利を得た年、名義）。どの言語でも訳さない
    nonisolated static let notice = "© 2026 Takumi Muraishi"

    /// 権利をすべて留保することまで書いた表示。決まった言い回しなので訳さない
    nonisolated static let allRightsReserved = "\(notice). All rights reserved."

    /// 著作権表示の下に出す説明（無断で複製・改変・再配布できないこと）。表示言語に合わせて訳す
    nonisolated static let explanation: LocalizedStringResource = """
        The programs, artwork, and text in this app are protected by copyright. \
        They may not be copied, modified, or redistributed without permission.
        """
}
