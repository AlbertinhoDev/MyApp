//MARK: - EncoderServiceLogic

import Foundation

protocol EncoderServiceLogic {
    func encode(value: Encodable) throws -> Data
}
