import SwiftUI

/// A flexible flow layout for wrapping chips and tags across multiple lines.
public struct FlowLayout: Layout {
    public var spacing: CGFloat = 8

    public init(spacing: CGFloat = 8) {
        self.spacing = spacing
    }

    public func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let rows = computeRows(proposal: proposal, subviews: subviews)
        var totalHeight: CGFloat = 0
        for row in rows {
            totalHeight += row.height + spacing
        }
        return CGSize(width: proposal.width ?? 300, height: max(0, totalHeight - spacing))
    }

    public func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let rows = computeRows(proposal: proposal, subviews: subviews)
        var currentY = bounds.minY

        for row in rows {
            var currentX = bounds.minX
            for index in row.indices {
                let view = subviews[index]
                let size = view.sizeThatFits(.unspecified)
                view.place(at: CGPoint(x: currentX, y: currentY), proposal: .unspecified)
                currentX += size.width + spacing
            }
            currentY += row.height + spacing
        }
    }

    private struct Row {
        var indices: [Int] = []
        var width: CGFloat = 0
        var height: CGFloat = 0
    }

    private func computeRows(proposal: ProposedViewSize, subviews: Subviews) -> [Row] {
        let maxWidth = proposal.width ?? 300
        var rows: [Row] = []
        var currentRow = Row()

        for index in subviews.indices {
            let size = subviews[index].sizeThatFits(.unspecified)
            if currentRow.width + size.width > maxWidth, !currentRow.indices.isEmpty {
                rows.append(currentRow)
                currentRow = Row()
            }
            currentRow.indices.append(index)
            currentRow.width += size.width + spacing
            currentRow.height = max(currentRow.height, size.height)
        }
        if !currentRow.indices.isEmpty {
            rows.append(currentRow)
        }
        return rows
    }
}
