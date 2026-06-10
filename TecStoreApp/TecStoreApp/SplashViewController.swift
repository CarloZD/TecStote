import UIKit

class SplashViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
    }

    @IBAction func btnEmpezar(_ sender: UIButton) {

        let storyboard = UIStoryboard(
            name: "Main",
            bundle: nil
        )

        let loginVC = storyboard.instantiateViewController(
            withIdentifier: "LoginViewController"
        )

        navigationController?.pushViewController(
            loginVC,
            animated: true
        )
    }
}
