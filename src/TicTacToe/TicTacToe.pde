//Ivan Montano

GameManager gameManager;

void setup() {
  size(600, 600);
  textAlign(CENTER, CENTER);
  imageMode(CENTER);
  gameManager = new GameManager();
}

void draw() {
  background(255);
  gameManager.display();
}

void mousePressed() {
  if (gameManager.screen.equals("welcome")) {
    if (mouseY < height / 2) {
      gameManager.startGame(3, 3);
    } else {
      gameManager.startGame(8, 4);
    }
  } else if (gameManager.screen.equals("playing")) {
    int col = mouseX / gameManager.board.cellSize;
    int row = mouseY / gameManager.board.cellSize;
    gameManager.makeMove(col, row);
  } else if (gameManager.screen.equals("win")) {
    gameManager.showWelcome();
  }
}

