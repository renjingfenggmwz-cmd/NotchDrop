//
//  TrayDrop+PasteView.swift
//  NotchDrop
//
//  A square next to AirDrop: tap to keep the copied text,
//  or turn on "Auto" to keep everything you copy.
//

import Pow
import SwiftUI

struct PasteView: View {
    @StateObject var vm: NotchViewModel
    @StateObject var tvm = TrayDrop.shared

    @State var trigger: UUID = .init()

    var body: some View {
        RoundedRectangle(cornerRadius: vm.cornerRadius)
            .foregroundStyle(.white.opacity(0.1))
            .overlay { label }
            .aspectRatio(1, contentMode: .fit)
            .changeEffect(
                .spray(origin: UnitPoint(x: 0.5, y: 0.5)) {
                    Image(systemName: "text.quote")
                        .foregroundStyle(.white)
                },
                value: trigger
            )
    }

    var label: some View {
        VStack(spacing: 6) {
            VStack(spacing: 8) {
                Image(systemName: "doc.on.clipboard")
                Text(NSLocalizedString("Paste", comment: "Save the clipboard text to the tray"))
            }
            .font(.system(.headline, design: .rounded))
            .contentShape(Rectangle())
            .onTapGesture {
                trigger = .init()
                tvm.saveClipboard()
            }
            autoToggle
        }
    }

    var autoToggle: some View {
        Text(
            tvm.autoSaveClipboard
                ? NSLocalizedString("Auto: On", comment: "Clipboard auto-save is on")
                : NSLocalizedString("Auto: Off", comment: "Clipboard auto-save is off")
        )
        .font(.system(.caption2, design: .rounded))
        .padding(.horizontal, 6)
        .padding(.vertical, 2)
        .background(
            Capsule()
                .foregroundStyle(tvm.autoSaveClipboard ? Color.green.opacity(0.5) : Color.white.opacity(0.15))
        )
        .contentShape(Capsule())
        .onTapGesture { tvm.autoSaveClipboard.toggle() }
        .animation(vm.animation, value: tvm.autoSaveClipboard)
    }
}
