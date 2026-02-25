// MARK: - SetUserDefaultsRepositoryImplement

import Foundation

final class SetUserDefaultsRepositoryImplement {
    private let dataSource: UserDefaultsDataSourceLogic
    
    init(
        dataSource: UserDefaultsDataSourceLogic
    ) {
        self.dataSource = dataSource
    }
}

extension SetUserDefaultsRepositoryImplement: SetUserDafaultsRepositoryLogic {
    func set<T>(value: T, forKey key: String) {
        dataSource.set(value: value, forKey: key)
    }
}
