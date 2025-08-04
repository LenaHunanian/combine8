import UIKit
import Combine

class MyClass {
    @Published var isLoading: Bool = false
    
    private var cancellable : AnyCancellable?
    
    init () {
        cancellable = $isLoading
            .sink { newValue in
                print("state changed: \(newValue)")
            }
    }
    deinit {
        cancellable?.cancel()
    }
}

let myClass = MyClass()
myClass.isLoading = true
myClass.isLoading = false

