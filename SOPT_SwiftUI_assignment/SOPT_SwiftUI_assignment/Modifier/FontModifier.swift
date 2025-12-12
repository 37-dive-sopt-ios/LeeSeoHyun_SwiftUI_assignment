//
//  FontModifier.swift
//  SOPT_SwiftUI_assignment
//
//  Created by 이서현 on 12/11/25.
//

import SwiftUI

struct FontModifier: ViewModifier {
    let type: Font.CustomPretendard
    let color: Color
    
    func body(content: Content) -> some View {
        content
            .font(type.font)
            .kerning(type.kerning)
            .foregroundStyle(color)
    }
}

extension View {
    func fontStyle(
        _ type: Font.CustomPretendard,
        color: Color
    ) -> some View {
        self.modifier(
            FontModifier(
                type: type,
                color: color
            )
        )
    }
}
