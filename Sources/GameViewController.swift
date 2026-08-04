import UIKit
import SpriteKit

class GameViewController: UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        navigationController?.navigationBar.isHidden = true

        let skView = SKView(frame: view.bounds)
        view.addSubview(skView)

        let scene = GameScene(size: skView.bounds.size)
        skView.presentScene(scene)
        skView.ignoresSiblingOrder = true
    }

    override var shouldAutorotate: Bool {
        return false
    }

    override var supportedInterfaceOrientations: UIInterfaceOrientationMask {
        return .portrait
    }

    override var preferredInterfaceOrientationForPresentation: UIInterfaceOrientation {
        return .portrait
    }

    override var prefersStatusBarHidden: Bool {
        return true
    }
}
