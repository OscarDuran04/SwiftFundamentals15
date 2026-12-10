
import UIKit

class ViewController: UIViewController {

    var listOfWords = ["buccaneer", "swift", "glorious", "incandescent", "bug", "program"]
    let incorrectMovesAllowed = 7

    var totalWins = 0 {
        didSet {
            newRound()
        }
    }

    var totalLosses = 0 {
        didSet {
            newRound()
        }
    }

    var currentGame: Game!

    @IBOutlet weak var treeImageView: UIImageView!
    @IBOutlet weak var correctWordLabel: UILabel!
    @IBOutlet weak var scoreLabel: UILabel!
    @IBOutlet var letterButtons: [UIButton]!

    @IBAction func letterButtonPressed(_ sender: UIButton) {
        guard let letterString = sender.configuration?.title
            ?? sender.title(for: .normal)
            ?? sender.currentTitle,
              let letter = letterString.lowercased().first else {
            return
        }

        sender.isEnabled = false
        currentGame.playerGuessed(letter: letter)
        updateGameState()
    }

    func newRound() {
        if !listOfWords.isEmpty {
            let newWord = listOfWords.removeFirst()

            currentGame = Game(
                word: newWord,
                incorrectMovesRemaining: incorrectMovesAllowed,
                guessedLetters: []
            )

            enableLetterButtons(true)
            updateUI()
        } else {
            enableLetterButtons(false)
        }
    }

    func enableLetterButtons(_ enable: Bool) {
        for button in letterButtons {
            button.isEnabled = enable
        }
    }

    func updateUI() {
        var letters = [String]()

        for letter in currentGame.formattedWord {
            letters.append(String(letter))
        }

        let wordWithSpacing = letters.joined(separator: " ")
        correctWordLabel.text = wordWithSpacing

        scoreLabel.text = "Wins: \(totalWins), Losses: \(totalLosses)"

        treeImageView.image = UIImage(
            named: "Tree \(currentGame.incorrectMovesRemaining)"
        )
    }

    
    func updateGameState() {
        if currentGame.incorrectMovesRemaining == 0 {
            correctWordLabel.text = currentGame.word.uppercased()

            let alert = UIAlertController(
                title: "Round Over!",
                message: "The correct word was \(currentGame.word.uppercased()).",
                preferredStyle: .alert
            )

            alert.addAction(UIAlertAction(title: "Continue", style: .default) { _ in
                self.totalLosses += 1
            })

            present(alert, animated: true)

        } else if currentGame.word == currentGame.formattedWord {
            totalWins += 1
        } else {
            updateUI()
        }
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        newRound()
    }
}
