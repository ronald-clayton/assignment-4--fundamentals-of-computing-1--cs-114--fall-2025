
final int LIMIT = 9;
char[] board = new char[LIMIT];

void boardStart() {
  for (int i = 0; i < LIMIT; i++) {
    board[i] = '-'; 
  }
}

void computerTurn(){
  
  ArrayList<Integer> emptySquares = new ArrayList<Integer>();
  
  for (int i = 0; i < LIMIT; i++) {
   if (board[i] == '-') {
     emptySquares.add(i);
   }
  }
  
  if (emptySquares.size() > 0) {
    int randIndex = (int) random(emptySquares.size());
    int square = emptySquares.get(randIndex);
    board[square] = 'X';
     println("Computer played in square " + square);
  } else {
    println("No empty squares Left");
   }
  }

char checkWinner() {
  int[][] lines = {
    {0, 1, 2}, {3, 4, 5}, {6, 7, 8},
    {0, 3, 6}, {1, 4, 7}, {2, 5, 8},
    {0, 4, 8}, {2, 4, 6}
  };
  
  for (int i = 0; i < lines.length; i++) {
    int a = lines[i][0], b = lines[i][1], c = lines[i][2];
    if (board[a] != '-' && board[a] == board[b] && board[b] == board[c]) {
      return board[a];
  }
 }
  return '-';
}

boolean isDraw() {
  for (int i = 0; i < LIMIT; i++) {
    if (board[i] == '-') return false;
  }
  return true;
}
