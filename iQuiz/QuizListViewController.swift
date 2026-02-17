//
//  QuizListViewController.swift
//  iQuiz
//
//  Displays a TableView of quiz topics with icon, title, and short description.
//

import UIKit

final class QuizListViewController: UITableViewController {

    private let cellReuseId = "QuizCell"
    private var quizzes: [Quiz] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "iQuiz"
        quizzes = QuizRepository.quizzes
        setupToolbar()
    }

    private func setupToolbar() {
        navigationItem.rightBarButtonItem = UIBarButtonItem(
            title: "Settings",
            style: .plain,
            target: self,
            action: #selector(showSettings)
        )
    }

    @objc private func showSettings() {
        let alert = UIAlertController(
            title: "Settings",
            message: "Settings go here",
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }

    // MARK: - Table view data source

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        quizzes.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: cellReuseId)
            ?? UITableViewCell(style: .subtitle, reuseIdentifier: cellReuseId)
        let quiz = quizzes[indexPath.row]
        cell.textLabel?.text = String(quiz.title.prefix(30))
        cell.detailTextLabel?.text = quiz.description
        cell.imageView?.image = UIImage(systemName: quiz.iconName)
        cell.accessoryType = .disclosureIndicator
        return cell
    }

    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        72
    }
}
