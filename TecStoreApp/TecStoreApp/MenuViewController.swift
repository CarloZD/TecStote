import UIKit
import CoreData

class MenuViewController: UIViewController {

    // MARK: - Outlets

    @IBOutlet weak var lblBienvenida: UILabel!

    @IBOutlet weak var lblProductos: UILabel!
    @IBOutlet weak var lblClientes: UILabel!
    @IBOutlet weak var lblVentas: UILabel!

    @IBOutlet weak var searchBar: UISearchBar!

    @IBOutlet weak var collectionView: UICollectionView!

    // MARK: - Variables

    var productos: [Producto] = []
    var productosFiltrados: [Producto] = []

    // MARK: - Core Data

    var context: NSManagedObjectContext {
        let appDelegate = UIApplication.shared.delegate as! AppDelegate
        return appDelegate.persistentContainer.viewContext
    }

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()

        configurarVista()
        configurarCollectionView()

        cargarProductos()
        cargarContadores()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)

        cargarProductos()
        cargarContadores()
    }

    // MARK: - Configuración

    func configurarVista() {

        searchBar.delegate = self

        lblBienvenida.text = "Bienvenido a TecStore"

        navigationController?.navigationBar.isHidden = true
    }

    func configurarCollectionView() {

        collectionView.delegate = self
        collectionView.dataSource = self
    }

    // MARK: - Cargar Datos

    func cargarProductos() {

        let request: NSFetchRequest<Producto> = Producto.fetchRequest()

        do {

            productos = try context.fetch(request)
            productosFiltrados = productos

            collectionView.reloadData()

        } catch {

            print(error.localizedDescription)
        }
    }

    func cargarContadores() {

        lblProductos.text = "\(contarProductos())"
        lblClientes.text = "\(contarClientes())"
        lblVentas.text = "\(contarVentas())"
    }

    // MARK: - Contadores

    func contarProductos() -> Int {

        let request: NSFetchRequest<Producto> = Producto.fetchRequest()

        do {
            return try context.count(for: request)
        } catch {
            return 0
        }
    }

    func contarClientes() -> Int {

        let request: NSFetchRequest<Cliente> = Cliente.fetchRequest()

        do {
            return try context.count(for: request)
        } catch {
            return 0
        }
    }

    func contarVentas() -> Int {

        let request: NSFetchRequest<Venta> = Venta.fetchRequest()

        do {
            return try context.count(for: request)
        } catch {
            return 0
        }
    }
}

// MARK: - CollectionView

extension MenuViewController:
UICollectionViewDelegate,
UICollectionViewDataSource,
UICollectionViewDelegateFlowLayout {

    func collectionView(
        _ collectionView: UICollectionView,
        numberOfItemsInSection section: Int
    ) -> Int {

        return productosFiltrados.count
    }

    func collectionView(
        _ collectionView: UICollectionView,
        cellForItemAt indexPath: IndexPath
    ) -> UICollectionViewCell {

        let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: "ProductoCell",
            for: indexPath
        ) as! ProductoCollectionViewCell

        let producto = productosFiltrados[indexPath.row]

        cell.lblNombre.text = producto.nombre
        cell.lblPrecio.text = "S/ \(producto.precio)"
        cell.lblStock.text = "Stock: \(producto.stock)"

        return cell
    }

    func collectionView(
        _ collectionView: UICollectionView,
        layout collectionViewLayout: UICollectionViewLayout,
        sizeForItemAt indexPath: IndexPath
    ) -> CGSize {

        let ancho = (collectionView.frame.width - 15) / 2

        return CGSize(width: ancho, height: 120)
    }

    func collectionView(
        _ collectionView: UICollectionView,
        didSelectItemAt indexPath: IndexPath
    ) {

        let producto = productosFiltrados[indexPath.row]

        print(producto.nombre ?? "")
    }
}

// MARK: - SearchBar

extension MenuViewController: UISearchBarDelegate {

    func searchBar(
        _ searchBar: UISearchBar,
        textDidChange searchText: String
    ) {

        if searchText.isEmpty {

            productosFiltrados = productos

        } else {

            productosFiltrados = productos.filter {

                ($0.nombre ?? "")
                    .lowercased()
                    .contains(searchText.lowercased())
            }
        }

        collectionView.reloadData()
    }
}
