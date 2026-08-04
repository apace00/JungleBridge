import SpriteKit

class GameScene: SKScene {
    var olanLogo: SKShapeNode!
    var obstacles: [SKNode] = []
    var velocityY: CGFloat = 0
    var gameRunning = false
    var gameOver = false
    var score = 0
    var scoreLabel: SKLabelNode!

    let gravity: CGFloat = -0.6
    let flapPower: CGFloat = 15
    let pipeDistance: CGFloat = 150
    let pipeGap: CGFloat = 140
    let spawnDistance: CGFloat = 100

    let obstacleNames = ["📉 Bad Grades", "😢 Sadness", "🔧 Engineering", "⚠️ Woes"]
    let obstacleColors: [UIColor] = [
        UIColor(red: 0.8, green: 0.2, blue: 0.2, alpha: 1),
        UIColor(red: 0.4, green: 0.4, blue: 0.8, alpha: 1),
        UIColor(red: 0.2, green: 0.8, blue: 0.2, alpha: 1),
        UIColor(red: 0.8, green: 0.8, blue: 0.2, alpha: 1)
    ]

    override func didMove(to view: SKView?) {
        super.didMove(to: view)

        backgroundColor = SKColor(red: 0.5, green: 0.8, blue: 1, alpha: 1)

        setupGame()
    }

    func setupGame() {
        removeAllChildren()
        obstacles.removeAll()
        velocityY = 0
        gameRunning = false
        gameOver = false
        score = 0

        createOlanLogo()
        createScoreLabel()
        createStartPrompt()
    }

    func createOlanLogo() {
        olanLogo = SKShapeNode(circleOfRadius: 25)
        olanLogo.fillColor = .blue
        olanLogo.strokeColor = .darkGray
        olanLogo.lineWidth = 2
        olanLogo.position = CGPoint(x: size.width * 0.2, y: size.height / 2)
        olanLogo.name = "olanLogo"

        let logoLabel = SKLabelNode(fontNamed: "Arial")
        logoLabel.text = "O"
        logoLabel.fontSize = 30
        logoLabel.fontColor = .white
        logoLabel.position = CGPoint.zero
        logoLabel.zPosition = 1
        olanLogo.addChild(logoLabel)

        addChild(olanLogo)
    }

    func createScoreLabel() {
        scoreLabel = SKLabelNode(fontNamed: "Arial")
        scoreLabel.text = "Score: 0"
        scoreLabel.fontSize = 28
        scoreLabel.fontColor = .black
        scoreLabel.position = CGPoint(x: size.width / 2, y: size.height - 40)
        scoreLabel.zPosition = 100
        addChild(scoreLabel)
    }

    func createStartPrompt() {
        let startLabel = SKLabelNode(fontNamed: "Arial")
        startLabel.text = "Tap to Start!"
        startLabel.fontSize = 32
        startLabel.fontColor = .black
        startLabel.position = CGPoint(x: size.width / 2, y: size.height / 2)
        startLabel.name = "startPrompt"
        startLabel.zPosition = 50
        addChild(startLabel)
    }

    func startGame() {
        gameRunning = true
        gameOver = false
        childNode(withName: "startPrompt")?.removeFromParent()

        spawnObstacle()
        run(SKAction.repeatForever(
            SKAction.sequence([
                SKAction.wait(forDuration: 2.5),
                SKAction.run { self.spawnObstacle() }
            ])
        ), withKey: "spawnTimer")
    }

    func spawnObstacle() {
        let randomIndex = Int.random(in: 0..<obstacleNames.count)
        let obstacleColor = obstacleColors[randomIndex]
        let obstacleName = obstacleNames[randomIndex]

        let topHeight = CGFloat.random(in: (pipeGap + 80)...(size.height - 60))
        let bottomHeight = size.height - topHeight - pipeGap

        let topPipe = createPipe(height: topHeight, color: obstacleColor, name: obstacleName, position: CGPoint(x: size.width + 30, y: topHeight / 2), flipped: false)
        let bottomPipe = createPipe(height: bottomHeight, color: obstacleColor, name: obstacleName, position: CGPoint(x: size.width + 30, y: size.height - bottomHeight / 2), flipped: true)

        let pipeGroup = SKNode()
        pipeGroup.addChild(topPipe)
        pipeGroup.addChild(bottomPipe)
        pipeGroup.name = "pipeGroup"

        addChild(pipeGroup)
        obstacles.append(pipeGroup)

        let moveAction = SKAction.moveTo(x: -50, duration: 4)
        let removeAction = SKAction.sequence([
            moveAction,
            SKAction.run { pipeGroup.removeFromParent() }
        ])
        pipeGroup.run(removeAction)

        let scoreAction = SKAction.sequence([
            SKAction.wait(forDuration: 2),
            SKAction.run { [weak self] in
                if let olanX = self?.olanLogo.position.x, olanX > (self?.size.width ?? 0) * 0.5 {
                    self?.score += 1
                    self?.scoreLabel.text = "Score: \(self?.score ?? 0)"
                }
            }
        ])
        pipeGroup.run(scoreAction)
    }

    func createPipe(height: CGFloat, color: UIColor, name: String, position: CGPoint, flipped: Bool) -> SKNode {
        let pipe = SKShapeNode(rectOf: CGSize(width: 60, height: height))
        pipe.fillColor = color
        pipe.strokeColor = color.withAlphaComponent(0.8)
        pipe.lineWidth = 2
        pipe.position = position
        pipe.name = "pipe"
        pipe.zPosition = 10

        let label = SKLabelNode(fontNamed: "Arial")
        label.text = name
        label.fontSize = 12
        label.fontColor = .white
        label.numberOfLines = 1
        label.position = CGPoint.zero
        label.zPosition = 1
        pipe.addChild(label)

        return pipe
    }

    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        if !gameRunning && !gameOver {
            startGame()
        } else if gameRunning {
            flap()
        } else if gameOver {
            setupGame()
        }
    }

    func flap() {
        velocityY = flapPower
    }

    override func update(_ currentTime: TimeInterval) {
        if !gameRunning {
            return
        }

        velocityY += gravity
        olanLogo.position.y += velocityY

        if olanLogo.position.y < 20 {
            endGame()
        }
        if olanLogo.position.y > size.height - 20 {
            olanLogo.position.y = size.height - 20
            velocityY = 0
        }

        checkCollisions()
    }

    func checkCollisions() {
        for obstacle in obstacles {
            if let pipeGroup = obstacle as? SKNode {
                for pipe in pipeGroup.children {
                    if let pipe = pipe as? SKShapeNode {
                        let distance = hypot(
                            olanLogo.position.x - pipe.position.x,
                            olanLogo.position.y - pipe.position.y
                        )
                        if distance < 50 {
                            endGame()
                            return
                        }
                    }
                }
            }
        }
    }

    func endGame() {
        if !gameOver {
            gameOver = true
            gameRunning = false
            removeAction(forKey: "spawnTimer")

            let gameOverLabel = SKLabelNode(fontNamed: "Arial")
            gameOverLabel.text = "Game Over!\nFinal Score: \(score)\nTap to Play Again"
            gameOverLabel.numberOfLines = 3
            gameOverLabel.fontSize = 28
            gameOverLabel.fontColor = .black
            gameOverLabel.position = CGPoint(x: size.width / 2, y: size.height / 2)
            gameOverLabel.zPosition = 100
            addChild(gameOverLabel)

            let blinkAction = SKAction.sequence([
                SKAction.run { olanLogo.fillColor = .red },
                SKAction.wait(forDuration: 0.1),
                SKAction.run { olanLogo.fillColor = .blue },
                SKAction.wait(forDuration: 0.1)
            ])
            olanLogo.run(SKAction.repeat(blinkAction, count: 3))
        }
    }
}
