//
//  MusicFeedViewController.swift
//  Swift_DIP_Practice
//
//  Created by Aditya Machhaiya on 29/03/26.
//


import UIKit

class MusicFeedViewController: UIViewController {
    
    // MARK: - Properties
    private let viewModel: MusicProvider // The Injected Dependency
    private var songs: [Song] = []
    
    // UI Components
    private let tableView: UITableView = {
        let table = UITableView()
        table.translatesAutoresizingMaskIntoConstraints = false // Enable Auto Layout
        table.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        return table
    }()

    // MARK: - Init
    init(viewModel: MusicProvider) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) { 
        fatalError("Use init(viewModel:)") 
    }

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        addTableView()
        loadData()
    }

    // MARK: - Setup
    private func setupUI() {
        view.backgroundColor = .systemBackground
        title = viewModel.genreTitle
        navigationController?.navigationBar.prefersLargeTitles = true
        
        
    }
    
    private func addTableView(){
        // Add Subview
        view.addSubview(tableView)
        tableView.dataSource = self // Set Delegate
        
        // --- NSLayoutConstraints ---
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.topAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ])
    }

    private func loadData() {
        // Fetching data from the injected ViewModel
        self.songs = viewModel.fetchSongs()
        tableView.reloadData()
    }
}

// MARK: - UITableViewDataSource Extension
extension MusicFeedViewController: UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return songs.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        // Using subtitle style to show Artist names
        let cell = UITableViewCell(style: .subtitle, reuseIdentifier: "cell")
        let song = songs[indexPath.row]
        
        cell.textLabel?.text = song.title
        cell.detailTextLabel?.text = song.artist
        cell.accessoryType = .disclosureIndicator
        
        return cell
    }
}
