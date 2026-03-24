import UIKit

class ViewController: UIViewController {

    // MARK: - Outlets
    @IBOutlet weak var displayLabel: UILabel!

    // MARK: - Variables
    var firstNumber: Int = 0
    var currentNumber: Int = 0
    var operation: Int = 0
    var isTypingNumber = false

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        displayLabel.text = "0"
    }

    // MARK: - Actions

    // Number buttons (0–9)
    @IBAction func numberPressed(_ sender: UIButton) {
        let digit = sender.tag

        if isTypingNumber {
            displayLabel.text = displayLabel.text! + String(digit)
        } else {
            displayLabel.text = String(digit)
            isTypingNumber = true
        }

        currentNumber = Int(displayLabel.text!)!
    }

    // Operation buttons (+, -, *, /)
    @IBAction func operationPressed(_ sender: UIButton) {
        firstNumber = currentNumber
        operation = sender.tag
        isTypingNumber = false
    }

    // Equals button (=)
    @IBAction func equalsPressed(_ sender: UIButton) {
        var result = 0

        switch operation {
        case 10: // +
            result = firstNumber + currentNumber
        case 11: // -
            result = firstNumber - currentNumber
        case 12: // *
            result = firstNumber * currentNumber
        case 13: // /
            if currentNumber != 0 {
                result = firstNumber / currentNumber
            } else {
                displayLabel.text = "Error"
                return
            }
        default:
            return
        }

        displayLabel.text = String(result)
        currentNumber = result
        isTypingNumber = false
    }

    // Clear button (C)
    @IBAction func clearPressed(_ sender: UIButton) {
        firstNumber = 0
        currentNumber = 0
        operation = 0
        isTypingNumber = false
        displayLabel.text = "0"
    }
}


