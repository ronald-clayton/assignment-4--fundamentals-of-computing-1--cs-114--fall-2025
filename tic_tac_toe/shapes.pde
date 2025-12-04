void drawBoard() {
 for (int i = 0; i < LIMIT; i++) {
   int row = i / 3, col = i % 3;
   
   float x = colX[col], y = rowY[row];
   float w = colX[col + 1] - colX[col], h = rowY[row + 1] -y;
   
   if (board[i] == 'X') drawX(x, y, w, h);
   if (board[i] == 'O') drawO(x, y, w, h);
 }
}

void drawX(float x, float y, float w, float h){
 strokeWeight(8); stroke(0);
 float m = 20;
 line(x + m, y + m, x + w - m, y + h - m);
 line(x + w - m, y + m, x + m, y + h - m);

}

void drawO(float x, float y, float w, float h) {
 strokeWeight(8); stroke(0); noFill();
 ellipse(x + w / 2, y + h / 2, w * .8, h * .8);
}
