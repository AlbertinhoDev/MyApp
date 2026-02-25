// MARK: - UserDefaults Service Implementation

extension Login {
    final class UserDefaultsService {
        private var setValue: SetUserDefaultsUseCaseLogic?
        private var getValue: GetUserDefaultsUseCaseLogic?
        
        init() {
            let dataSource = UserDefaultsManager()
            let setRepository = SetUserDefaultsRepositoryImplement(dataSource: dataSource)
            let getRepository = GetUserDefaultsRepositoryImplement(dataSource: dataSource)
            setValue = SetUserDefaultsUseCaseImplement(repository: setRepository)
            getValue = GetUserDefaultsUseCaseImplement(repository: getRepository)
        }
    }
}

extension Login.UserDefaultsService: Login.UserDefaultsServiceLogic {
    func set<T>(value: T, forKey key: String) {
        setValue?.execute(value: value, forKey: key)
    }
    
    func get<T>(forKey key: String, defaultValue: T) -> T {
        if let getValue {
            return getValue.execute(forKey: key, defaultValue: defaultValue)
        } else {
            return defaultValue
        }
    }
}
