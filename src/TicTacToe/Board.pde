//Bulat Urmeyev

class Board {
  int boardSize;
  int winLength;
  int cellSize;
  char[][] cells;
  PImage xImage;
  PImage oImage;

  Board(int size, int winCount) {
    boardSize = size;
    winLength = winCount;
    cellSize = width / boardSize;
    cells = new char[boardSize][boardSize];
    xImage = loadImage("x.png");
    oImage = loadImage("o.png");
  }

  void display() {
    stroke(0);
    strokeWeight(3);
    for (int i = 1; i < boardSize; i++) {
      line(i * cellSize, 0, i * cellSize, height);
      line(0, i * cellSize, width, i * cellSize);
    }

    for (int r = 0; r < boardSize; r++) {
      for (int c = 0; c < boardSize; c++) {
        float x = c * cellSize + cellSize / 2.0;
        float y = r * cellSize + cellSize / 2.0;
        float markSize = cellSize * 0.65;

        if (cells[r][c] == 'X') {
          image(xImage, x, y, markSize, markSize);
        } else if (cells[r][c] == 'O') {
          image(oImage, x, y, markSize, markSize);
        }
      }
    }
  }

  boolean placeMark(int c, int r, char player) {
    if (c >= 0 && c < boardSize && r >= 0 && r < boardSize && cells[r][c] == '\0') {
      cells[r][c] = player;
      return true;
    }
    return false;
  }

  boolean checkWin(char p) {
    int[] dRow = {0, 1, 1, 1};
    int[] dCol = {1, 0, 1, -1};

    for (int r = 0; r < boardSize; r++) {
      for (int c = 0; c < boardSize; c++) {
        for (int dir = 0; dir < 4; dir++) {
          if (hasLineFrom(r, c, dRow[dir], dCol[dir], p)) {
            return true;
          }
        }
      }
    }
    return false;
  }

  boolean hasLineFrom(int r, int c, int stepR, int stepC, char p) {
    for (int i = 0; i < winLength; i++) {
      int nr = r + i * stepR;
      int nc = c + i * stepC;
      if (nr < 0 || nr >= boardSize || nc < 0 || nc >= boardSize) {
        return false;
      }
      if (cells[nr][nc] != p) {
        return false;
      }
    }
    return true;
  }

  boolean isFull() {
    for (int r = 0; r < boardSize; r++) {
      for (int c = 0; c < boardSize; c++) {
        if (cells[r][c] == '\0') return false;
      }
    }
    return true;
  }
}

