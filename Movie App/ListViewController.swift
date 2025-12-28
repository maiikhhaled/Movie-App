//
//  ListViewController.swift
//  Movie App
//
//  Created by mai K on 25/12/2025.
//

import UIKit

class ListViewController: UIViewController {
        
    
    //MARK: - IBoutLets
    @IBOutlet var tableView: UITableView!
    
    //MARK: - vars
    private var movies: [Movie] = []

    
    //MARK: - Life Cycle

    override func viewDidLoad() {
        super.viewDidLoad()
        setupNavigationBar()
        setupTableView()
        loadData()
        
      
    }
    //MARK: - setup

    private func setupNavigationBar() {
        title = "Movies List"
    }
    
    private func loadData() {
        movies = MoviesDataProvider.allMovies
    }
    private func setupTableView() {
        tableView.dataSource = self
        tableView.register(UINib(nibName: "ListViewCell", bundle: nil), forCellReuseIdentifier: "ListViewCell")
        tableView.delegate = self
        tableView.rowHeight = UITableView.automaticDimension
        tableView.estimatedRowHeight = 60
    }

}


extension ListViewController : UITableViewDataSource {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return movies.count
    }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return movies.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
      
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "ListViewCell" , for: indexPath) as? ListViewCell else {
            return UITableViewCell()
        }
        cell.layer.cornerRadius = 10
        cell.layer.borderWidth = 0.5
        cell.layer.borderColor = UIColor.secondaryLabel.cgColor
        cell.clipsToBounds = true
    
        let movie = movies[indexPath.row]
        cell.configure(movie: movie)
        return cell
    }
}


extension ListViewController : UITableViewDelegate {
    
    
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: false)
        let movie = movies[indexPath.row]
        let alert = UIAlertController(title: "Movie", message: movie.title, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "dismiss", style: .default))
        present(alert, animated: true)
    }
    
 
   
}
