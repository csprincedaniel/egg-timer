//
//  ViewController.swift
//  EggTimer
//
//  Created by Angela Yu on 08/07/2019.
//  Copyright © 2019 The App Brewery. All rights reserved.
//

import UIKit
import AVFoundation

class ViewController: UIViewController {
    let eggs = ["Soft":5*60, "Medium":7*60, "Hard":12*60]
    
    //5,7,12
    var ans : Int = 0
    var timer: Timer?
    var totalTime : Int = 0
    var player: AVAudioPlayer?
    
    @IBOutlet weak var progressBar: UIProgressView!

    @IBOutlet weak var titleLabel: UILabel!
    @IBAction func hardnessSelected(_ sender: UIButton) {
        let chosen = sender.currentTitle!
        ans = eggs[chosen]!
        totalTime = ans


        timer?.invalidate()
        timer = Timer.scheduledTimer(timeInterval: 1, target: self, selector: #selector(callback), userInfo: nil, repeats: true)
        
    }
    
    @objc func callback() {
        print(ans)
        if ans > 0 {
            ans = ans - 1
            progressBar.progress = 1 - (Float(ans) / Float(totalTime))
        } else {
            timer?.invalidate()
            titleLabel.text = "Done!"
            playSound()
        }
    }
    
    func playSound() {
        guard let url = Bundle.main.url(forResource: "alarm_sound", withExtension: "mp3") else {
            print("Sound file not found")
            return
        }

        do {
            player = try AVAudioPlayer(contentsOf: url)
            player?.prepareToPlay()
            player?.play()
        } catch {
            print("Error playing sound: \(error)")
        }
    }
}
