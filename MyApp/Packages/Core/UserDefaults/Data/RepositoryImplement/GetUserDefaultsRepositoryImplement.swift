// MARK: - GetUserDefaultsRepositoryImplement

import Foundation

final class GetUserDefaultsRepositoryImplement {
    private let dataSource: UserDefaultsDataSourceLogic
    
    init(
        dataSource: UserDefaultsDataSourceLogic
    ) {
        self.dataSource = dataSource
    }
}

extension GetUserDefaultsRepositoryImplement: GetUserDafaultsRepositoryLogic {
    func get<T>(forKey key: String, defaultValue: T) -> T {
        dataSource.get(forKey: key, defaultValue: defaultValue)
    }
}
