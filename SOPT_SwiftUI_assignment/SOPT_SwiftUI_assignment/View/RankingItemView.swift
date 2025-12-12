//
//  RankingItemView.swift
//  SOPT_SwiftUI_assignment
//
//  Created by 이서현 on 12/12/25.
//

import SwiftUI

struct RankingItemView: View {
    let foodImage: Image
    let storeName: String
    let starImage: Image
    let menuName: String
    let score: String
    let reviewCount: String
    let discountPercent: String
    let price: String
    let notPrice: String
    let leastPrice: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            foodImage
                .resizable()
                .frame(width: 145, height: 145)
                .clipShape(RoundedRectangle(cornerRadius: 8))
                .padding(.bottom, 9)
                .lineLimit(1)
            HStack(spacing: 0) {
                Text(storeName)
                    .modifier(FontModifier(type: .body_r_12, color: .baeminGray600))
                    .padding(.trailing, 5)
                starImage
                    .resizable()
                    .frame(width: 11, height: 10)
                Text(score)
                    .modifier(FontModifier(type: .body_r_12, color: .baeminGray600))
                    .padding(.trailing, 4)
                Text(reviewCount)
                    .modifier(FontModifier(type: .body_r_12, color: .baeminGray600))
            }
            .padding(.bottom, 6)
            Text(menuName)
                .modifier(FontModifier(type: .body_r_14, color: .baeminBlack))
                .padding(.trailing, 5)
                .padding(.bottom, 6)
            HStack(spacing: 0) {
                Text(discountPercent)
                    .modifier(FontModifier(type: .head_b_14, color: .baeminRed))
                    .padding(.trailing, 6)
                Text("\(price)원")
                    .modifier(FontModifier(type: .head_b_14, color: .baeminBlack))
            }
            Text(notPrice)
                .modifier(FontModifier(type: .body_r_12, color: .baeminGray600))
                .padding(.bottom, 6)
            Text(leastPrice)
                .modifier(FontModifier(type: .head_b_13, color: .baeminPurple))
        }
    }
}
