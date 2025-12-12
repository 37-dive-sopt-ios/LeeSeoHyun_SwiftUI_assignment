//
//  ItemView.swift
//  SOPT_SwiftUI_assignment
//
//  Created by 이서현 on 12/11/25.
//

import SwiftUI

struct ItemView: View {
    var itemImage: Image
    var itemTitle: String
    
    var body: some View {
        VStack(spacing: 0) {
            itemImage
                .resizable()
                .scaledToFill()
                .frame(width: 58, height: 58)
                .clipShape(RoundedRectangle(cornerRadius: 20))
            Text(itemTitle)
                .modifier(FontModifier(type: .body_r_14, color: .baeminBlack))
        }
        .frame(width: 62, height: 78)
    }
}
