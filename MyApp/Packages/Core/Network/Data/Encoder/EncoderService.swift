//MARK: - EncoderService

import Foundation

final class EncoderService {}

extension EncoderService: EncoderServiceLogic {
    func encode(value: Encodable) throws -> Data {
        return try JSONEncoder().encode(value)
    }
}
