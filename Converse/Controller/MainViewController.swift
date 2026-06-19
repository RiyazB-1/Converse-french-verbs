//
//  MainViewController.swift
//  Converse
//
//  Created by english on 2023-11-15.
//

import UIKit

struct Verb {
    let infinitive: String
    let conjugations: [String: [String: String]]
}

class MainViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {

    @IBOutlet weak var secondUIView: UIView!
    @IBOutlet weak var tvVerbs: UITableView!
    @IBOutlet weak var customCell: UITableViewCell!
    
    @IBOutlet weak var btnVerb: UIButton!
    
    var verbs: [Verb] = [
        Verb(
            infinitive: "run",
            conjugations: [
                "present": [
                    "firstPersonSingular": "I run",
                    "secondPersonSingular": "You run",
                    "thirdPersonSingular": "He/She/It runs",
                    "firstPersonPlural": "We run",
                    "secondPersonPlural": "You run",
                    "thirdPersonPlural": "They run"
                ]
            ]
        ),
        Verb(
            infinitive: "eat",
            conjugations: [
                "present": [
                    "firstPersonSingular": "I eat",
                    "secondPersonSingular": "You eat",
                    "thirdPersonSingular": "He/She/It eats",
                    "firstPersonPlural": "We eat",
                    "secondPersonPlural": "You eat",
                    "thirdPersonPlural": "They eat"
                ]
            ]
        )
    ]

    override func viewDidLoad() {
        super.viewDidLoad()
        secondUIView.layer.cornerRadius = 20
        tvVerbs.dataSource = self
        tvVerbs.delegate = self
        tvVerbs.register(CustomCell.self, forCellReuseIdentifier: "CustomCell")

    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
            return verbs.count
        }

        func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
            guard let cell = tableView.dequeueReusableCell(withIdentifier: "CustomCell", for: indexPath) as? CustomCell else {
                fatalError("Unable to dequeue CustomCell.")
            }

            let verb = verbs[indexPath.row]
            if let label = cell.infinitiveLabel {
                label.text = verb.infinitive
            } else {
                print("Error: Infinitive label is nil.")
            }

            return cell
        }
    
    
    @IBAction func btnFetchVerbTouchUpInside(_ sender: Any) {
        
        if Context.loggedUserToken == nil {
            print("Login first!!")
            return
        }
        
        FrenchVerbAPI.getVerb(verb: "Habiter") {verb in print(verb.fullDescription)
            
        }failHandler: { httpStatusCode, errorMessage in
            print("Failed to fetch")
        }
    }
    
}
