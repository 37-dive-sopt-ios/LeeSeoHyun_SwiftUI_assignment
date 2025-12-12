//
//  Fonts+.swift
//  SOPT_SwiftUI_assignment
//
//  Created by 이서현 on 12/11/25.
//

import Foundation
import SwiftUI

extension Font {
    
    enum Pretendard {
        case bold
        case semibold
        case regular
        
        var value: String {
            switch self {
            case .bold:
                return "Pretendard-Bold"
            case .semibold:
                return "Pretendard-SemiBold"
            case .regular:
                return "Pretendard-Regular"
            }
        }
    }
    
    enum CustomPretendard {
        case head_b_24
        case head_b_18
        case head_b_16
        case head_b_14
        case head_b_13
        case title_sb_18
        case title_sb_14
        case title_sb_10
        case body_r_14
        case body_r_13
        case body_r_12
        case body_r_10
    }
    
    static func pretendard(type: Pretendard, size: CGFloat) -> Font {
        return .custom(type.value, size: size)
    }
    
    static var head_b_24: Font {
        return .pretendard(type: .bold, size: 24)
    }
    static var head_b_18: Font {
        return .pretendard(type: .bold, size: 18)
    }
    static var head_b_16: Font {
        return .pretendard(type: .bold, size: 16)
    }
    static var head_b_14: Font {
        return .pretendard(type: .bold, size: 14)
    }
    static var head_b_13: Font {
        return .pretendard(type: .bold, size: 13)
    }
    static var title_sb_18: Font {
        return .pretendard(type: .semibold, size: 18)
    }
    static var title_sb_14: Font {
        return .pretendard(type: .semibold, size: 14)
    }
    static var title_sb_10: Font {
        return .pretendard(type: .semibold, size: 10)
    }
    static var body_r_14: Font {
        return .pretendard(type: .regular, size: 14)
    }
    static var body_r_13: Font {
        return .pretendard(type: .regular, size: 13)
    }
    static var body_r_12: Font {
        return .pretendard(type: .regular, size: 12)
    }
    static var body_r_10: Font {
        return .pretendard(type: .regular, size: 10)
    }
}

extension Font.CustomPretendard {
    var font: Font {
        switch self {
        case .head_b_24:
            return .head_b_24
        case .head_b_18:
            return .head_b_18
        case .head_b_16:
            return .head_b_16
        case .head_b_14:
            return .head_b_14
        case .head_b_13:
            return .head_b_13
        case .title_sb_18:
            return .title_sb_18
        case .title_sb_14:
            return .title_sb_14
        case .title_sb_10:
            return .title_sb_10
        case .body_r_14:
            return .body_r_14
        case .body_r_13:
            return .body_r_13
        case .body_r_12:
            return .body_r_12
        case .body_r_10:
            return .body_r_10
        }
    }
    
    var kerning: CGFloat {
        switch self {
        case .head_b_24, .head_b_18, .head_b_16:
            return -0.2
        case .title_sb_18, .body_r_13, .body_r_12:
            return -0.3
        case .head_b_14, .body_r_14, .body_r_10:
            return -0.4
        case .head_b_13, .title_sb_14, .title_sb_10:
            return -0.6
        }
    }
}
