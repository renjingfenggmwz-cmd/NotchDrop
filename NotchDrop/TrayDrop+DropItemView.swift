//
//  TrayDrop+DropItemView.swift
//  NotchDrop
//
//  Created by 秋星桥 on 2024/7/8.
//

import Foundation
import Pow
import SwiftUI
import UniformTypeIdentifiers

struct DropItemView: View {
    let item: TrayDrop.DropItem
    @StateObject var vm: NotchViewModel
    @StateObject var tvm = TrayDrop.shared

    @State var hover = false
    @State var copiedToken: UUID?

    var body: some View {
        preview
            .contentShape(Rectangle())
            .transition(.asymmetric(
                insertion: .opacity.combined(with: .scale),
                removal: .movingParts.poof
            ))
            .contentShape(Rectangle())
            .onHover { hover = $0 }
            .scaleEffect(hover ? 1.05 : 1.0)
            .animation(vm.animation, value: hover)
            // Right-click (or two-finger click on a trackpad) shows a menu.
            .contextMenu {
                Button(role: .destructive) {
                    tvm.delete(item.id)
                } label: {
                    Label(
                        NSLocalizedString("Delete", comment: "Delete a tray item"),
                        systemImage: "trash"
                    )
                }
            }
            .onTapGesture {
                guard !vm.optionKeyPressed else { return }
                if item.isText {
                    // Text goes back on the clipboard, ready for Command-V.
                    // The notch stays open, so more cards can be copied.
                    tvm.copyToClipboard(item)
                    showCopied()
                    return
                }
                vm.notchClose()
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                    NSWorkspace.shared.open(item.storageURL)
                }
            }
            .overlay {
                Image(systemName: "xmark.circle.fill")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .foregroundStyle(.red)
                    .background(Color.white.clipShape(Circle()).padding(1))
                    .frame(width: vm.spacing, height: vm.spacing)
                    .opacity(vm.optionKeyPressed ? 1 : 0)
                    .scaleEffect(vm.optionKeyPressed ? 1 : 0.5)
                    .animation(vm.animation, value: vm.optionKeyPressed)
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topTrailing)
                    .offset(x: vm.spacing / 2, y: -vm.spacing / 2)
                    .onTapGesture { tvm.delete(item.id) }
            }
            .overlay(alignment: .top) {
                if copiedToken != nil { copiedBadge }
            }
            .animation(vm.animation, value: copiedToken)
    }

    /// A short "Copied" sign, so the user knows the click worked.
    var copiedBadge: some View {
        HStack(spacing: 2) {
            Image(systemName: "checkmark")
            Text(NSLocalizedString("Copied", comment: "Text was copied to the clipboard"))
        }
        .font(.system(.caption2, design: .rounded).bold())
        .padding(.horizontal, 6)
        .padding(.vertical, 3)
        .background(Capsule().foregroundStyle(.green.opacity(0.9)))
        .offset(y: 20)
        .transition(.scale.combined(with: .opacity))
        .allowsHitTesting(false)
    }

    func showCopied() {
        vm.hapticSender.send()
        let token = UUID()
        copiedToken = token
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.2) {
            // Only hide it if no newer click showed it again.
            if copiedToken == token { copiedToken = nil }
        }
    }

    @ViewBuilder
    var preview: some View {
        if let text = item.text {
            textPreview(text)
                .help(text)
                .draggable(text)
        } else {
            filePreview
                .draggable(item)
        }
    }

    var filePreview: some View {
        VStack {
            Image(nsImage: item.workspacePreviewImage)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(maxWidth: 64)
            Text(item.fileName)
                .multilineTextAlignment(.center)
                .font(.system(.footnote, design: .rounded))
                .frame(maxWidth: 64)
        }
    }

    func textPreview(_ text: String) -> some View {
        VStack {
            Text(text.trimmingCharacters(in: .whitespacesAndNewlines))
                .font(.system(size: 9, design: .rounded))
                .lineLimit(5)
                .multilineTextAlignment(.leading)
                .frame(width: 56, height: 56, alignment: .topLeading)
                .padding(4)
                .background(
                    RoundedRectangle(cornerRadius: 8)
                        .foregroundStyle(.white.opacity(0.15))
                )
            Text(NSLocalizedString("Text", comment: "Label under a text item in the tray"))
                .multilineTextAlignment(.center)
                .font(.system(.footnote, design: .rounded))
                .frame(maxWidth: 64)
        }
    }
}
