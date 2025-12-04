boolean gameEnd = false;

final float[] colX = new float[4];
final float[] rowY = new float[4];


void setup() {
  size(500, 500);
 
 float thirdW = width / 3;
 float thirdH = height / 3;
 
 for (int i = 0; i < 4; i++) {
 colX[i] = thirdW * i;  
 rowY[i] = thirdH * i;
 
 }
  
  boardStart();
  computerTurn();
 
}

void draw() {
  background(200);
  
  stroke(255, 165, 0);
 
  line(colX[1], 0, colX[1], height);
  line(colX[2], 0, colX[2], height);
  line(0, rowY[1], width, rowY[1]);
  line(0, rowY[2], width, rowY[2]);  
  
  drawBoard();
}

void keyPressed() {
  if (gameEnd) {
    println("Game Ended.");
    return;
  }
  
  int square = key - '0';
  
  if (square >= 0 && square < 9) {
  if (board[square] == '-') {
    
    board[square] = 'O';
    println("Player 1 played in square" + square);
    
    char winner = checkWinner();
    if (winner == 'O') {
      println("Player wins 1 Wins");
      gameEnd = true;
      return;
    }
    
    computerTurn();
    
    winner = checkWinner();
    if (winner == 'X') {
      println("Computer wins");
      gameEnd = true;
      return;
    }
    
    if (isDraw()) {
      println("No one has won");
      gameEnd = true;
      return;
    }
      println("Game is still in play");
  } else {
    println("Square " + square + " is already used.");
  }
  } else {
    println("Wrong key pressed. Please press keys 0-8.");
  }
}
