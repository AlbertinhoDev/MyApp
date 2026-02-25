

import Foundation

protocol Auth0TokenDataSourceLogic {
    func getCurrentSession() async throws-> AuthSession
}
