//
//  Ext+FileProvider.swift
//  NotchDrop
//
//  Created by 秋星桥 on 2024/7/8.
//

import Cocoa
import Foundation
import UniformTypeIdentifiers

extension NSItemProvider {
    private func duplicateToOurStorage(_ url: URL?) throws -> URL {
        guard let url else { throw NSError() }
        let temp = temporaryDirectory
            .appendingPathComponent("TemporaryDrop")
            .appendingPathComponent(UUID().uuidString)
            .appendingPathComponent(url.lastPathComponent)
        try? FileManager.default.createDirectory(
            at: temp.deletingLastPathComponent(),
            withIntermediateDirectories: true
        )
        try FileManager.default.copyItem(at: url, to: temp)
        return temp
    }

    /// True when this drag is a card from our own tray.
    var isTrayItem: Bool {
        hasItemConformingToTypeIdentifier(UTType.notchDropTrayItem.identifier)
    }

    /// The stored file of a card dragged from our own tray, if it still exists.
    func trayItemStorageURL() -> URL? {
        assert(!Thread.isMainThread)
        guard isTrayItem else { return nil }
        var id: UUID?
        let sem = DispatchSemaphore(value: 0)
        _ = loadDataRepresentation(forTypeIdentifier: UTType.notchDropTrayItem.identifier) { data, _ in
            if let data, let text = String(data: data, encoding: .utf8) { id = UUID(uuidString: text) }
            sem.signal()
        }
        sem.wait()
        guard let id else { return nil }
        let url = DispatchQueue.main.sync { TrayDrop.shared.items.first { $0.id == id }?.storageURL }
        guard let url, FileManager.default.fileExists(atPath: url.path) else { return nil }
        return url
    }

    func convertToFilePathThatIsWhatWeThinkItWillWorkWithNotchDrop() -> URL? {
        // A card from our tray: use the real stored file, not the file promise.
        if let stored = trayItemStorageURL() { return stored }
        var url: URL?
        let sem = DispatchSemaphore(value: 0)
        _ = loadObject(ofClass: URL.self) { item, _ in
            url = try? self.duplicateToOurStorage(item)
            sem.signal()
        }
        sem.wait()
        if url == nil {
            loadInPlaceFileRepresentation(
                forTypeIdentifier: UTType.data.identifier
            ) { input, _, _ in
                defer { sem.signal() }
                url = try? self.duplicateToOurStorage(input)
            }
            sem.wait()
        }
        return url
    }
}

extension [NSItemProvider] {
    func interfaceConvert() -> [URL]? {
        let urls = compactMap { provider -> URL? in
            provider.convertToFilePathThatIsWhatWeThinkItWillWorkWithNotchDrop()
        }
        guard urls.count == count else {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                NSAlert.popError(NSLocalizedString("One or more files failed to load", comment: ""))
            }
            return nil
        }
        return urls
    }
}
