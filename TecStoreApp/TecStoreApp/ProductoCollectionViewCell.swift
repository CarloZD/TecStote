import UIKit

class ProductoCollectionViewCell: UICollectionViewCell {

    @IBOutlet weak var lblNombre: UILabel!
    @IBOutlet weak var lblPrecio: UILabel!
    @IBOutlet weak var lblStock: UILabel!

    override func awakeFromNib() {
        super.awakeFromNib()

        layer.cornerRadius = 15
        layer.borderWidth = 1
        layer.borderColor = UIColor.systemOrange.cgColor
    }
}
