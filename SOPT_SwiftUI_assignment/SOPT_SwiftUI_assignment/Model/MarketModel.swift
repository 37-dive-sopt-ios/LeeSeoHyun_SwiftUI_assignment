//
//  MarketModel.swift
//  SOPT_SwiftUI_assignment
//
//  Created by 이서현 on 12/11/25.
//

import SwiftUI

struct MarketModel: Identifiable {
    let id = UUID()
    let marketImage: Image
    let marketLabel: String
    
    static let mockData: [MarketModel] = [
        MarketModel(marketImage: Image(.baeminDiscountIcon), marketLabel: "B마트"),
        MarketModel(marketImage: Image(.baeminDiscountIcon), marketLabel: "CU"),
        MarketModel(marketImage: Image(.baeminDiscountIcon), marketLabel: "이마트슈퍼"),
        MarketModel(marketImage: Image(.baeminDiscountIcon), marketLabel: "홈플러스"),
        MarketModel(marketImage: Image(.baeminDiscountIcon), marketLabel: "GS25"),
        MarketModel(marketImage: Image(.baeminDiscountIcon), marketLabel: "이마트24")
    ]
}
