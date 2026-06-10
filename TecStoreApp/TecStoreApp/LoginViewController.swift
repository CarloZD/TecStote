import UIKit
import CoreData

class LoginViewController: UIViewController {

    @IBOutlet weak var txtUsuario: UITextField!
    @IBOutlet weak var txtPassword: UITextField!
    @IBOutlet weak var btnLogin: UIButton!
    @IBOutlet weak var btnRegistro: UIButton!

    override func viewDidLoad() {
        super.viewDidLoad()
        configurarUI()
    }

    func configurarUI() {
        estilizarTextField(txtUsuario, icono: "person.fill")
        estilizarTextField(txtPassword, icono: "lock.fill")
        txtPassword.isSecureTextEntry = true

        btnLogin.layer.cornerRadius = 22
        btnLogin.backgroundColor = .systemOrange
        btnLogin.tintColor = .white
        btnLogin.layer.shadowColor = UIColor.black.cgColor
        btnLogin.layer.shadowOpacity = 0.15
        btnLogin.layer.shadowOffset = CGSize(width: 0, height: 4)
        btnLogin.layer.shadowRadius = 8

        btnRegistro.backgroundColor = UIColor.systemOrange.withAlphaComponent(0.85)
        btnRegistro.tintColor = .white
        btnRegistro.layer.cornerRadius = 22
    }

    func estilizarTextField(_ textField: UITextField, icono: String) {
        textField.backgroundColor = .white
        textField.layer.cornerRadius = 17
        textField.layer.shadowColor = UIColor.black.cgColor
        textField.layer.shadowOpacity = 0.08
        textField.layer.shadowOffset = CGSize(width: 0, height: 3)
        textField.layer.shadowRadius = 5
        textField.layer.borderWidth = 1
        textField.layer.borderColor = UIColor.systemOrange.cgColor

        let iconView = UIImageView(image: UIImage(systemName: icono))
        iconView.tintColor = .gray
        iconView.contentMode = .scaleAspectFit
        iconView.frame = CGRect(x: 15, y: 0, width: 20, height: 20)

        let container = UIView(frame: CGRect(x: 0, y: 0, width: 50, height: 20))
        container.addSubview(iconView)
        textField.leftView = container
        textField.leftViewMode = .always
        textField.borderStyle = .none
    }

    @IBAction func btnIngresar(_ sender: UIButton) {
        guard let usuario = txtUsuario.text, !usuario.isEmpty,
              let password = txtPassword.text, !password.isEmpty else {
            mostrarAlerta(titulo: "Campos vacíos", mensaje: "Ingrese usuario y contraseña")
            return
        }

        // Validación con Core Data (usuarios registrados)
        if validarCredenciales(usuario: usuario, password: password) {
            irAlMenu()
        } else {
            mostrarAlerta(titulo: "Error", mensaje: "Usuario o contraseña incorrectos")
        }
    }

    @IBAction func btnRegistro(_ sender: UIButton) {
        let registroVC = UIStoryboard(name: "Main", bundle: nil)
            .instantiateViewController(withIdentifier: "RegistroUsuarioViewController")
        navigationController?.pushViewController(registroVC, animated: true)
    }

    // MARK: - Helpers

    func validarCredenciales(usuario: String, password: String) -> Bool {
        let appDelegate = UIApplication.shared.delegate as! AppDelegate
        let context = appDelegate.persistentContainer.viewContext

        let request = NSFetchRequest<NSFetchRequestResult>(entityName: "Usuario")
        request.predicate = NSPredicate(
            format: "nombreUsuario == %@ AND password == %@",
            usuario, password
        )

        let count = (try? context.count(for: request)) ?? 0
        return count > 0
    }

    func irAlMenu() {
        let menuVC = UIStoryboard(name: "Main", bundle: nil)
            .instantiateViewController(withIdentifier: "MenuViewController")
        navigationController?.pushViewController(menuVC, animated: true)
    }

    func mostrarAlerta(titulo: String, mensaje: String) {
        let alerta = UIAlertController(title: titulo, message: mensaje, preferredStyle: .alert)
        alerta.addAction(UIAlertAction(title: "Aceptar", style: .default))
        present(alerta, animated: true)
    }
}
