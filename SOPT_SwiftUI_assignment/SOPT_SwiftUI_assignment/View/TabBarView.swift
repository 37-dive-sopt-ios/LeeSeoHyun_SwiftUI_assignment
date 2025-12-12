//
//  TabBarView.swift
//  SOPT_SwiftUI_assignment
//
//  Created by 이서현 on 12/12/25.
//

import SwiftUI

struct TabBarView: View {
    
    enum AppTab: Int {
        case home = 0
        case shopping
        case heart
        case order
        case myList
    }
    
    @State private var selectedTab: AppTab
    
    init(defaultTab: AppTab = .home) {
        _selectedTab = State(initialValue: defaultTab)
    }
    
    var body: some View {
        HStack {
            TabView(selection: $selectedTab) {
                Tab("홈", image: "home_Icon", value: AppTab.home) {
                    MainView()
                }
                Tab("장보기.쇼핑", image: "shopping_Icon", value: AppTab.shopping) {
                    EmptyView()
                }
                Tab("찜", image: "heart_Icon", value: AppTab.heart) {
                    EmptyView()
                }
                Tab("주문내역", image: "order_Icon", value: AppTab.order) {
                    EmptyView()
                }
                Tab("마이배민", image: "face_Icon", value: AppTab.myList) {
                    EmptyView()
                }
            }
            .tint(.baeminBlack)
        }
    }
}
