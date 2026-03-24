//
//  ViewController.swift
//  Lab5.1
//
//  Created by radin on 2026-03-23.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var label: UILabel!
    var item: EmojiEntry?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        label.text = "\(item?.emoji ?? "")\(item?.meaning ?? "No item selected")"
    }


}

