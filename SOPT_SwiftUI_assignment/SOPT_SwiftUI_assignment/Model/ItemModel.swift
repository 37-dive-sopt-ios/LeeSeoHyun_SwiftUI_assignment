//
//  MarketModel.swift
//  SOPT_SwiftUI_assignment
//
//  Created by 이서현 on 12/11/25.
//

import SwiftUI


struct ItemModel: Identifiable {
    let id = UUID()
    let itemImage: Image
    let itemLabel: String
    
    static let mockData: [ItemModel] = [
        ItemModel(itemImage: Image(.baeminClubIcon), itemLabel: "한그릇"),
        ItemModel(itemImage: Image(.baeminDiscountIcon), itemLabel: "치킨"),
        ItemModel(itemImage: Image(.baeminDiscountIcon), itemLabel: "카페.디저트"),
        ItemModel(itemImage: Image(.baeminDiscountIcon), itemLabel: "피자"),
        ItemModel(itemImage: Image(.baeminDiscountIcon), itemLabel: "분식"),
        ItemModel(itemImage: Image(.baeminDiscountIcon), itemLabel: "고기"),
        ItemModel(itemImage: Image(.baeminClubIcon), itemLabel: "찜.탕"),
        ItemModel(itemImage: Image(.baeminDiscountIcon), itemLabel: "야식"),
        ItemModel(itemImage: Image(.baeminDiscountIcon), itemLabel: "패스트푸드"),
        ItemModel(itemImage: Image(.baeminDiscountIcon), itemLabel: "픽업")
    ]
}
