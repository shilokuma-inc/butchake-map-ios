//
//  AppCopyrightTests.swift
//  ButchakeMapTests
//

@testable import ButchakeMap
import Foundation
import Testing

/// 設定と書体のライセンスの画面に出す、このアプリの著作権表示
struct AppCopyrightTests {
    @Test
    func noticeAndAllRightsReserved() {
        #expect(AppCopyright.notice == "© 2026 Takumi Muraishi")
        #expect(AppCopyright.allRightsReserved == "© 2026 Takumi Muraishi. All rights reserved.")
    }

    /// 年と名義が、リポジトリの LICENSE の 1 行目（Copyright (c) 2026 Takumi Muraishi. All rights reserved.）と同じ
    @Test
    func noticeMatchesLicense() throws {
        let license = try String(contentsOf: RepositoryFile.url("LICENSE"), encoding: .utf8)
        let firstLine = try #require(license.split(separator: "\n").first.map(String.init))
        let holder = AppCopyright.notice.replacingOccurrences(of: "© ", with: "")
        #expect(firstLine == "Copyright (c) \(holder). All rights reserved.")
    }

    /// App Store の著作権表示（AppStore/metadata/shared.json の copyright）と同じ。
    /// shared.json に copyright が無いあいだは飛ばす（メタデータの反映スクリプトが copyright に対応していないため、まだ書いていない）
    @Test(.enabled(if: RepositoryFile.appStoreCopyright() != nil, "shared.json に copyright が無い"))
    func noticeMatchesAppStoreMetadata() throws {
        #expect(RepositoryFile.appStoreCopyright() == AppCopyright.notice)
    }

    @Test
    func explanationIsLocalized() {
        #expect(localized(AppCopyright.explanation, "ja") == "このアプリのプログラム・絵・文章は、著作権で保護されています。許可なく複製・改変・再配布することはできません。")
        #expect(
            localized(AppCopyright.explanation, "en")
                == "The programs, artwork, and text in this app are protected by copyright. "
                + "They may not be copied, modified, or redistributed without permission."
        )
    }

    private func localized(_ resource: LocalizedStringResource, _ language: String) -> String {
        var resource = resource
        resource.locale = Locale(identifier: language)
        return String(localized: resource)
    }
}

/// リポジトリのファイル（テストは Simulator で動くので、ビルドした Mac のリポジトリのファイルを #filePath からたどって読める）
private enum RepositoryFile {
    nonisolated static func url(_ path: String) -> URL {
        URL(filePath: #filePath)
            .deletingLastPathComponent()
            .deletingLastPathComponent()
            .appending(path: path)
    }

    /// AppStore/metadata/shared.json の copyright（ファイルか項目が無ければ nil）
    nonisolated static func appStoreCopyright() -> String? {
        guard let data = try? Data(contentsOf: url("AppStore/metadata/shared.json")),
              let object = try? JSONSerialization.jsonObject(with: data) as? [String: Any] else {
            return nil
        }
        return object["copyright"] as? String
    }
}
