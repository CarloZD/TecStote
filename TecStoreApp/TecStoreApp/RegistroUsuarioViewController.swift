import UIKit
import CoreData

class RegistroUsuarioViewController: UIViewController {

    @IBOutlet weak var txtNombreCompleto: UITextField!
    @IBOutlet weak var txtUsuario: UITextField!
    @IBOutlet weak var txtPassword: UITextField!
    @IBOutlet weak var txtConfirmarPassword: UITextField!
    @IBOutlet weak var btnRegistrar: UIButton!

    var context: NSManagedObjectContext {
        let appDelegate = UIApplication.shared.delegate as! AppDelegate
        return appDelegate.persistentContainer.viewContext
    }

    override func viewDidLoad() {
        super.viewDidLoad()

        configurarUI()
    }

    func configurarUI() {

        estilizarTextField(
            txtNombreCompleto,
            icono: "person.text.rectangle"
        )

        estilizarTextField(
            txtUsuario,
            icono: "person.fill"
        )

        estilizarTextField(
            txtPassword,
            icono: "lock.fill"
        )

        estilizarTextField(
            txtConfirmarPassword,
            icono: "lock.rotation"
        )

        txtPassword.isSecureTextEntry = true
        txtConfirmarPassword.isSecureTextEntry = true

        btnRegistrar.backgroundColor = .systemOrange
        btnRegistrar.setTitleColor(.white, for: .normal)
        btnRegistrar.layer.cornerRadius = 15

        btnRegistrar.layer.shadowColor = UIColor.black.cgColor
        btnRegistrar.layer.shadowOpacity = 0.15
        btnRegistrar.layer.shadowOffset = CGSize(width: 0, height: 4)
        btnRegistrar.layer.shadowRadius = 6
    }

    func estilizarTextField(
        _ textField: UITextField,
        icono: String
    ) {

        textField.backgroundColor = .white

        textField.layer.cornerRadius = 15
        textField.layer.borderWidth = 1.5
        textField.layer.borderColor = UIColor.systemOrange.cgColor

        let imageView = UIImageView(
            image: UIImage(systemName: icono)
        )

        imageView.tintColor = .systemOrange
        imageView.contentMode = .scaleAspectFit
        imageView.frame = CGRect(
            x: 15,
            y: 0,
            width: 20,
            height: 20
        )

        let container = UIView(
            frame: CGRect(
                x: 0,
                y: 0,
                width: 45,
                height: 20
            )
        )

        container.addSubview(imageView)

        textField.leftView = container
        textField.leftViewMode = .always

        textField.borderStyle = .none
    }

    @IBAction func btnRegistrarTapped(_ sender: UIButton) {

        guard let nombre = txtNombreCompleto.text,
              let usuario = txtUsuario.text,
              let password = txtPassword.text,
              let confirmar = txtConfirmarPassword.text else {
            return
        }

        if nombre.isEmpty ||
           usuario.isEmpty ||
           password.isEmpty ||
           confirmar.isEmpty {

            mostrarAlerta(
                titulo: "Error",
                mensaje: "Complete todos los campos"
            )

            return
        }

        if password != confirmar {

            mostrarAlerta(
                titulo: "Error",
                mensaje: "Las contraseñas no coinciden"
            )

            return
        }

        let request = NSFetchRequest<Usuario>(
            entityName: "Usuario"
        )

        request.predicate = NSPredicate(
            format: "nombreUsuario == %@",
            usuario
        )

        do {

            let usuarios = try context.fetch(request)

            if !usuarios.isEmpty {

                mostrarAlerta(
                    titulo: "Error",
                    mensaje: "El usuario ya existe"
                )

                return
            }

            let nuevoUsuario = Usuario(
                context: context
            )

            nuevoUsuario.idUsuario =
                Int64(Date().timeIntervalSince1970)

            nuevoUsuario.nombreCompleto =
                nombre

            nuevoUsuario.nombreUsuario =
                usuario

            nuevoUsuario.password =
                password

            nuevoUsuario.estado =
                true

            try context.save()

            let alerta = UIAlertController(
                title: "Éxito",
                message: "Usuario registrado correctamente",
                preferredStyle: .alert
            )

            alerta.addAction(
                UIAlertAction(
                    title: "Aceptar",
                    style: .default
                ) { _ in

                    self.navigationController?
                        .popViewController(
                            animated: true
                        )
                }
            )

            present(alerta, animated: true)

        } catch {

            print(error.localizedDescription)

            mostrarAlerta(
                titulo: "Error",
                mensaje: "No se pudo registrar"
            )
        }
    }

    func mostrarAlerta(
        titulo: String,
        mensaje: String
    ) {

        let alerta = UIAlertController(
            title: titulo,
            message: mensaje,
            preferredStyle: .alert
        )

        alerta.addAction(
            UIAlertAction(
                title: "Aceptar",
                style: .default
            )
        )

        present(alerta, animated: true)
    }
}
