import SwiftUI

struct ContentView: View {

    var body: some View {
        Text("Lab Running — Check Console")
            .onAppear {
                runLabCode()
            }
    }

    func runLabCode() {

        // 1. Variable and constant
        var age: Int = 22
        let collegeName: String = "George Brown College"

        print("Age:", age)
        print("College:", collegeName)

        // 2. Function: sum of two integers
        func addNumbers(_ a: Int, _ b: Int) -> Int {
            a + b
        }

        let sum = addNumbers(5, 7)
        print("Sum:", sum)

        // 3. Greetings function
        func greetings(name: String) {
            print("Hello, \(name)! Welcome!")
        }

        greetings(name: "Arshia")

        // 4. First or last in array
        func isFirstOrLast(_ x: Int, in array: [Int]) -> Bool {
            return array.first == x || array.last == x
        }

        let numbers = [10, 20, 30, 40, 50]
        let x = 10
        let result = isFirstOrLast(x, in: numbers)
        print("Is X first or last?", result)

        // 5. score function
        func score(touchingPowerUp: Bool, touchingSeed: Bool) -> Bool {
            touchingPowerUp || touchingSeed
        }

        let scoreResult = score(touchingPowerUp: true, touchingSeed: true)
        print("Score result:", scoreResult)
    }
}

#Preview {
    ContentView()
}

