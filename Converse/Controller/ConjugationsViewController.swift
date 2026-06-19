//
//  ConjugationsViewController.swift
//  Converse
//
//  Created by english on 2023-11-29.
//

import UIKit

class ConjugationsViewController: UIViewController, UITableViewDataSource {

    
    @IBOutlet weak var listView: UITableView!
    
    var verb: Verb?

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Conjugations for \(verb?.infinitive ?? "")"
        listView.dataSource = self

        // Register the custom cell if you have one
        listView.register(UITableViewCell.self, forCellReuseIdentifier: "ConjugationCell")
    }

    // MARK: - UITableViewDataSource

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return verb?.conjugations["present"]?.count ?? 0
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "ConjugationCell", for: indexPath) ?? UITableViewCell(style: .default, reuseIdentifier: "ConjugationCell")

        if let conjugations = verb?.conjugations["present"] {
            let keys = Array(conjugations.keys).sorted()
            let key = keys[indexPath.row]
            let value = conjugations[key]

            cell.textLabel?.text = "\(key.capitalized): \(value ?? "")"
        }

        return cell
    }



}

