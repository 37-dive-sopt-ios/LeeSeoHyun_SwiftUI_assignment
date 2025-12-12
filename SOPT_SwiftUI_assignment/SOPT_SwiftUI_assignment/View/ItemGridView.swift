//
//  ItemGridView.swift
//  SOPT_SwiftUI_assignment
//
//  Created by 이서현 on 12/12/25.
//

import SwiftUI

struct ItemGridView: View {
    let items: [ItemModel]
    
    private let columns = Array(
        repeating: GridItem(.flexible(), spacing: 0), //저 가로 간격은 뭘 건드려야 하지?
        count: 5
    )
    
    var body: some View {
        VStack(spacing: 0) {
            LazyVGrid(columns: columns, alignment: .center, spacing: 8) {
                ForEach(items) { item in
                    ItemView(itemImage: item.itemImage, itemTitle: item.itemLabel)
                }
            }
            Divider()
                .padding(.top, 21)
                .padding(.bottom, 10)
            plusLabel
        }
    }
    
    private var plusLabel: some View {
        HStack(spacing: 0) {
            Button(action: {}) {
                HStack(alignment: .center ,spacing: 0) {
                    Text("음식배달")
                        .fontStyle(.head_b_14, color: .baeminBlack)
                    Text("에서 더보기")
                        .fontStyle(.body_r_14, color: .baeminBlack)
                        .padding(.trailing, 4)
                    Image(.chevronRightIcon)
                        .resizable()
                        .frame(width: 12, height: 12)
                        .foregroundStyle(.baeminBlack)
                }
            }
        }
    }
}
