//
//  RankingView.swift
//  SOPT_SwiftUI_assignment
//
//  Created by 이서현 on 12/12/25.
//

import SwiftUI

struct RankingView: View {
    let items: [FoodModel]
    
    var body: some View {
        ZStack {
            LinearGradient(
                            colors: [
                                Color.baeminPurple
                                    .opacity(0.8),
                                Color.baeminWhite,
                                Color.baeminWhite
                            ],
                            startPoint: .top,
                            endPoint: .bottom
                        )
            VStack(alignment: .leading, spacing: 0) {
                topLabel
                rankingList
            }
            .padding(.horizontal, 16)
        }
    }
    
    private var topLabel: some View {
        HStack(spacing: 0) {
            Text("우리 동네 한그릇 인기 랭킹")
                .modifier(FontModifier(type: .title_sb_18, color: .baeminWhite))
            Image(.infoIcon)
                .resizable()
                .foregroundColor(.baeminWhite)
                .frame(width: 16, height: 16)
            Spacer()
            HStack(spacing: 4) {
                Text("전체보기")
                    .modifier(FontModifier(type: .body_r_14, color: .baeminWhite))
                Image(.chevronRightIcon)
                    .resizable()
                    .foregroundColor(.baeminWhite)
                    .frame(width: 12, height: 12)
            }
        }
        .padding(.top, 24)
        .padding(.bottom, 18)
    }
    
    private var rankingList: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            LazyHStack(spacing: 10) {
                ForEach(items) { item in
                    RankingItemView(
                        foodImage: item.foodImage,
                        storeName: item.storeName,
                        starImage: item.starImage,
                        menuName: item.menuName,
                        score: item.score,
                        reviewCount: item.reviewCount,
                        discountPercent: item.discountPercent,
                        price: item.price,
                        notPrice: item.notPrice,
                        leastPrice: item.leastPrice
                    )
                }
            }
        }
    }
}
