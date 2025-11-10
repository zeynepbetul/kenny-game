//
//  ViewController.swift
//  KennyGame
//
//  Created by Zeynep Betül Kaya on 8.11.2025.
//

import UIKit

class ViewController: UIViewController {
    
    // variables
    var score = 0
    var timerEnv = Timer()
    var timerKenny = Timer()
    var time = 0
    var highScore = 0
    var width_half = 0
    var height_half = 0
    var xLocation = 0
    var yLocation = 0
    let imageSize = 100
    
    // views
    @IBOutlet weak var timeLabel: UILabel!
    @IBOutlet weak var scoreLabel: UILabel!
    @IBOutlet weak var highScoreLabel: UILabel!
    @IBOutlet weak var kenny: UIImageView!

    override func viewDidLoad() {
        super.viewDidLoad()
        
        scoreLabel.text = "Score: \(score)"
        time = 10
        timeLabel.text = String(time)
        initializeTimers()
        
        width_half = Int(view.frame.size.width/2)
        height_half = Int(view.frame.size.height/2)
        
        let storedHighestScore = UserDefaults.standard.object(forKey: "highScore")
        
        if storedHighestScore == nil {
            highScoreLabel.text = "Highscore: \(highScore)"
        }
        
        if let prevHighestScore = storedHighestScore as? Int {
            highScoreLabel.text = "Highscore: \(prevHighestScore)"
            highScore = prevHighestScore
        }
        kenny.center = CGPoint(x: width_half, y: height_half)
        let gestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(didTapKenny))
        kenny.isUserInteractionEnabled = true
        kenny.addGestureRecognizer(gestureRecognizer)
        
    }
    
    @objc func envTime() {
        time -= 1
        timeLabel.text = String(time)
        if time == 0 {
            if score > highScore {
                highScoreLabel.text = "Highscore: \(score)"
                UserDefaults.standard.set(score, forKey: "highScore")
            }
            timerEnv.invalidate()
            timerKenny.invalidate()
            showAlert()
            }
    }
    
    @objc func relocateKenny() {
        xLocation = [width_half-100, width_half, width_half+100].randomElement()!
        yLocation = [height_half-100, height_half, height_half+100].randomElement()!
        kenny.center = CGPoint(x: xLocation, y: yLocation)
    }
    
    @objc func didTapKenny(_ sender: UITapGestureRecognizer) {
        let touchPoint = sender.location(in: view)
        
        let touchRect = CGRect(x: xLocation-50, y: yLocation-50, width: imageSize, height: imageSize)
        
        if touchRect.contains(touchPoint) {
            score += 1
        }
        scoreLabel.text = "Score: \(score)"
    }
    
    func initializeTimers() {
        timerEnv = Timer.scheduledTimer(timeInterval: 1, target: self, selector: #selector(envTime), userInfo: nil, repeats: true)
        timerKenny = Timer.scheduledTimer(timeInterval: 0.5, target: self, selector: #selector(relocateKenny), userInfo: nil, repeats: true)
    }
    
    func showAlert() {
        let alert = UIAlertController(title: "Time is up!", message: "Do you want to play again?", preferredStyle: UIAlertController.Style.alert)
        let okButton = UIAlertAction(title: "OK", style: UIAlertAction.Style.cancel, handler: nil)
        let replayButton = UIAlertAction(title: "Replay", style: UIAlertAction.Style.default, handler: { (UIAlertAction) in
            self.score = 0
            self.scoreLabel.text = "Score: \(self.score)"
            self.time = 10
            self.timeLabel.text = String(self.time)
            self.initializeTimers()
            self.xLocation = 1
            self.yLocation = 1
        })
        alert.addAction(okButton)
        alert.addAction(replayButton)
        self.present(alert, animated: true, completion: nil)
    }
}

