import Combine
import SwiftUI

extension FirstProfile.CreateProfile.BaseInfo {
    @Observable
    final class NamePageViewModel: FirstProfile.CreateProfile.BaseInfo.NamePageViewModelLogic {
        var isValidate: Bool = false
        var fullName: String = ""
        var hints: String = FirstProfile.CreateProfile.Content.BaseInfoPage.NamePage.baseInfo
        private let content = FirstProfile.CreateProfile.Content.BaseInfoPage.NamePage.self
    }
}

extension FirstProfile.CreateProfile.BaseInfo.NamePageViewModel {
    func validateButton() {
        if fullName.count >= 2 {
            isValidate = true
        } else {
            isValidate = false
        }
    }
    
    func updateHints() {
        switch fullName.count {
        case 0:
            hints = content.baseInfo
        default:
            hints = content.countSymbols
        }
    }
    
    func validateName() {
        var text = fullName
        
        if text.first?.isWhitespace == true {
            text = text.trimmingCharacters(in: .whitespaces)
        }
        
        let allowedRegex = try! NSRegularExpression(pattern: "[^A-Za-z\\-\\s]", options: [])
        let range = NSRange(location: 0, length: (text as NSString).length)
        text = allowedRegex.stringByReplacingMatches(in: text, options: [], range: range, withTemplate: "")
        
        let collapseSpacesRegex = try! NSRegularExpression(pattern: "\\s+", options: [])
        let collapseRange = NSRange(location: 0, length: (text as NSString).length)
        text = collapseSpacesRegex.stringByReplacingMatches(in: text, options: [], range: collapseRange, withTemplate: " ")
        
        let spaceAroundHyphenRegex = try! NSRegularExpression(pattern: " ?- ?", options: [])
        let hyphenRange = NSRange(location: 0, length: (text as NSString).length)
        text = spaceAroundHyphenRegex.stringByReplacingMatches(in: text, options: [], range: hyphenRange, withTemplate: "-")
        
        let multiHyphenRegex = try! NSRegularExpression(pattern: "-+", options: [])
        let multiHyphenRange = NSRange(location: 0, length: (text as NSString).length)
        text = multiHyphenRegex.stringByReplacingMatches(in: text, options: [], range: multiHyphenRange, withTemplate: "-")
        
        if text.count > 15 {
            text = String(text.prefix(15))
        }
        
        if text != fullName {
            fullName = text
        }
    }
}

