//
//  ProductViewController.swift
//  Product_Api
//
//  Created by Quick tech  on 14/10/24.
//

import UIKit

class ProductViewController: UIViewController {

    @IBOutlet weak var tableView: UITableView!
    
    private let viewmodel = ProductViewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.setUpTableView()
        self.fetchingProducts()
    }
    
    private func setUpTableView() {
        tableView.register(UINib(nibName: "ProductTableViewCell", bundle: nil), forCellReuseIdentifier: "ProductTableViewCell")
        tableView.delegate = self
        tableView.dataSource = self
    }
    
    private func fetchingProducts() {
        viewmodel.getttingProducts { [weak self] result in
            guard let self = self else { return }
            switch result {
            case .success(let products):
                self.viewmodel.product = products
                DispatchQueue.main.async {
                    self.tableView.reloadData()
                }
            case .failure(let error):
                print("Error Fetching Product : \(error.localizedDescription)")
            }
        }
    }
}

extension ProductViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewmodel.product.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "ProductTableViewCell", for: indexPath) as? ProductTableViewCell else { return UITableViewCell()}
        let product = viewmodel.product[indexPath.row]
        cell.title.text = product.title
        cell.descriptionLbl.text = product.description
        cell.price.text = "$\(product.price)"
        
        return cell
    }
    
    
}
