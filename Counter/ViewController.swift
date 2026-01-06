//
//  ViewController.swift
//  Counter
//
//  Created by Alexey Sorokin on 1/5/26.
//

import UIKit
import Foundation

class ViewController: UIViewController {
    let now = Date()
    var counter = 0
    
    override func viewDidLoad() {
        super.viewDidLoad()
        counterText.text = "Значение счётчика: \(counter)"
        counterLogs.text = "История изменений:"
        counterLogs.isEditable = false
    }
    
    func showDateTime() -> String {
        let customLocalized = Date.now.formatted(.dateTime.day().month().year().hour(.defaultDigits(amPM: .abbreviated)).minute())
        return customLocalized
    }
    
    @IBOutlet weak var counterText: UILabel!
    
    func scrollToButtonCounterLogs() {
        let bottom = NSRange(location: counterLogs.text.count - 1, length: 1)
            counterLogs.scrollRangeToVisible(bottom)
    }
    
    @IBAction func counterButton(_ sender: Any) {
        counter += 1
        counterText.text = "Значение счётчика: \(counter)"
        counterLogs.text += "\n\(showDateTime()) значение изменено на +1"
        scrollToButtonCounterLogs()
    }
    
    @IBAction func counterMinus(_ sender: Any) {
        if counter == 0 {
            counterLogs.text += "\n\(showDateTime()) попытка уменьшить значение счётчика ниже 0"
        }else {
            counter -= 1
            counterText.text = "Значение счётчика: \(counter)"
            counterLogs.text += "\n\(showDateTime()) значение изменено на -1"
        }
        scrollToButtonCounterLogs()
    }
    
    @IBAction func counterPlus(_ sender: Any) {
        counter += 1
        counterText.text = "Значение счётчика: \(counter)"
        counterLogs.text += "\n\(showDateTime()) значение изменено на +1"
        scrollToButtonCounterLogs()
    }
    
    @IBAction func counterReset(_ sender: Any) {
        if counter == 0 {
            return
        }else {
            counter = 0
            counterText.text = "Значение счётчика: \(counter)"
            counterLogs.text += "\n\(showDateTime()) значение изменено на 0"
            scrollToButtonCounterLogs()
        }
    }
    
    @IBOutlet weak var counterLogs: UITextView!
}
