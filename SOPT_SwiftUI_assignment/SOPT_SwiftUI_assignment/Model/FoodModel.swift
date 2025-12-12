//
//  FoodModel.swift
//  SOPT_SwiftUI_assignment
//
//  Created by 이서현 on 12/12/25.
//

import SwiftUI

struct FoodModel: Identifiable {
    let id = UUID()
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
    
    static let mockData: [FoodModel] = [
        FoodModel(foodImage: Image(.image2), storeName: "백억보쌈제육쌈밥", starImage: Image(.starIcon), menuName: "[든든한 한끼] 보쌈 막국수", score: "5.0", reviewCount: "(1,973)", discountPercent: "25%", price: "12,000원", notPrice: "16,000원", leastPrice: "최소주문금액 없음"),
        FoodModel(foodImage: Image(.image2), storeName: "백억보쌈제육쌈밥", starImage: Image(.starIcon), menuName: "(1인) 피자 + 사이드 Set", score: "5.0", reviewCount: "(1,973)", discountPercent: "20%", price: "12,000원", notPrice: "16,000원", leastPrice: "최소주문금액 없음"),
        FoodModel(foodImage: Image(.image2), storeName: "백억보쌈제육쌈밥", starImage: Image(.starIcon), menuName: "[든든한 한끼] 핫치즈 싸이순살", score: "5.0", reviewCount: "(1,973)", discountPercent: "25%", price: "12,000원", notPrice: "16,000원", leastPrice: "최소주문금액 없음"),
        FoodModel(foodImage: Image(.image2), storeName: "맥도날드", starImage: Image(.starIcon), menuName: "슈비버거", score: "5.0", reviewCount: "(2,210)", discountPercent: "10%", price: "9,000원", notPrice: "10,000원", leastPrice: "최소주문금액 없음")
    ]
}
