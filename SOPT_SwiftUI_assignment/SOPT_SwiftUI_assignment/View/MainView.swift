//
//  MainView.swift
//  SOPT_SwiftUI_assignment
//
//  Created by 이서현 on 12/11/25.
//

import SwiftUI

enum Segment: String, CaseIterable {
    case food = "음식배달"
    case pickUp = "픽업"
    case shopping = "장보기.쇼핑"
    case gift = "선물하기"
    case benefit = "혜택모아보기"
}

struct MainView: View {
    @State var selected: Segment = .food
    
    var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            LazyVStack {
                GradientView()
                SegmentScrollView(selected: $selected)
                SegmentItemGridView(segment: selected)
                MarketScrollView(items: MarketModel.mockData)
                AdvScrollView()
                RankingView(items: FoodModel.mockData)
            }
        }
    }
}

//MARK: - 상단 헤더

struct TopBannerView: View {
    var body: some View {
        HStack(spacing: 0) {
            HStack(spacing: 3) {
                Text("우리집")
                    .modifier(FontModifier(type: .head_b_16, color: .baeminBlack))
                Image(.polygon)
                    .resizable()
                    .frame(width: 8, height: 5)
            }
            Spacer()
            HStack(spacing: 12) {
                Group {
                    Image(.baeminDiscountIcon)
                        .resizable()
                    Image(.alarmIcon)
                        .resizable()
                    Image(.cartIcon)
                        .resizable()
                }
                .frame(width: 24, height: 24)
            }
        }
    }
}

// MARK: - SearchBar

struct SearchBarView: View {
    @State var text: String = ""
    var body: some View {
        HStack(spacing: 0) {
            TextField("찾아라! 맛있는 음식과 맛집", text: $text)
                .modifier(FontModifier(type: .body_r_14, color: .baeminGray300))
            Spacer()
            Image(.searchIcon)
                .resizable()
                .frame(width: 24, height: 24)
        }
        .padding(.vertical, 8)
        .padding(.horizontal, 17)
        .background(Color.baeminWhite)
        .clipShape(RoundedRectangle(cornerRadius: 50))
        .overlay(RoundedRectangle(cornerRadius: 50)
            .stroke(Color.baeminBlack)
        )
    }
}

// MARK: - Top Label

struct TopLabelView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Image(.topBanner)
                .resizable()
                .frame(width: 50, height: 16)
            HStack(spacing: 0) {
                Text("전상품 쿠폰팩 + 60%특가")
                    .modifier(FontModifier(type: .head_b_16, color: .baeminBlack))
                Image(.chevronRightIcon)
                    .resizable()
                    .frame(width: 12, height: 12)
                Spacer()
            }
        }
    }
}

// MARK: - 그라데이션

struct GradientView: View {
    var body: some View {
        VStack(spacing: 0) {
            TopBannerView()
                .padding(.bottom, 10)
            SearchBarView()
                .padding(.bottom, 24)
            TopLabelView()
        }
        .padding(.horizontal, 16)
        .padding(.top, 12)
        .padding(.bottom, 20)
        .background(
            LinearGradient(
                colors: [
                    Color.baeminWhite,
                    Color.baeminMint50010,
                    Color.baeminMint300
                        .opacity(0.55)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
        )
    }
}

// MARK: - SegmentView

struct SegmentScrollView: View {
    
    @Binding var selected: Segment
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            LazyHStack(spacing: 10) {
                ForEach(Segment.allCases, id: \.self) {segment in
                    VStack(spacing: 10) {
                        Text(segment.rawValue)
                            .modifier(FontModifier(type: selected == segment ? .head_b_18 : .title_sb_18, color: selected == segment ? .baeminBlack : .baeminGray300))
                        Rectangle()
                            .frame(width: 65, height: 3)
                            .foregroundStyle(
                                selected == segment ? .baeminBlack : .clear)
                            .shadow(radius: 4, x: 0, y: 4)
                    }
                    .onTapGesture {
                        withAnimation(.easeInOut) {
                            selected = segment
                        }
                    }
                }
            }
            .padding(.horizontal, 16)
        }
    }
}

// MARK: - SegmentItemGridView

struct SegmentItemGridView: View {
    let segment: Segment
    
    var body: some View {
        switch segment {
        case .food:
            ItemGridView(items: ItemModel.mockData)
        case .pickUp:
            EmptyView()
        case .shopping:
            EmptyView()
        case .gift:
            EmptyView()
        case .benefit:
            EmptyView()
        }
    }
}


// MARK: - LazyHStack 마트

struct MarketScrollView: View {
    let items: [MarketModel]
    
    var body: some View {
        VStack(spacing: 6) {
            Rectangle()
                .fill(Color.baeminBackgroundWhite)
                .frame(maxWidth: .infinity)
                .frame(height: 10)
                .padding(.top,10)
            ScrollView(.horizontal, showsIndicators: false) {
                LazyHStack(spacing: 9) {
                    ForEach(items) { item in
                        ItemView(
                            itemImage: item.marketImage,
                            itemTitle: item.marketLabel
                        )
                    }
                }
            }
            Rectangle()
                .fill(Color.baeminBackgroundWhite)
                .frame(maxWidth: .infinity)
                .frame(height: 10)
                .padding(.top,10)
        }
    }
}

// MARK: - 광고 수평 스크롤

struct AdvScrollView: View {
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            LazyHStack(spacing: 0) {
                ForEach(0..<5) { _ in
                    Image(.image1)
                        .resizable()
                        .scaledToFit()
                        .frame(maxWidth: .infinity)
                        .frame(height: 100)
                }
            }
        }
    }
}
