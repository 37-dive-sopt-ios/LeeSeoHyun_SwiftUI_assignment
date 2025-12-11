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
