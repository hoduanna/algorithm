int n = 8;
int[][] val = new int[3][n];
int[][] pat = { {1, 0, 0}, {0, 1, 0}, {0, 0, 1}, {1, 0, 1} };
int[][] pre = { {1, 2}, {0, 2, 3}, {0, 1}, {1} };
int[][] C = new int[n][4];
int[][] before = new int[n][4];
int[] choice = new int[n];

void setup() {
  size(600, 300);
  for (int r = 0; r < 3; r++) {
    for (int c = 0; c < n; c++) {
      val[r][c] = int(random(-9, 10));
    }
  }

  for (int i = 0; i < n; i++) {
    for (int p = 0; p < 4; p++) {
      int w = 0;
      for (int r = 0; r < 3; r++) {
        if (pat[p][r] == 1) {
          w = w + val[r][i];
        }
      }
      if (i == 0) {
        C[i][p] = w;
        before[i][p] = -1;
      } else {
        int bestQ = pre[p][0];
        for (int k = 0; k < pre[p].length; k++) {
          int q = pre[p][k];
          if (C[i - 1][q] > C[i - 1][bestQ]) {
            bestQ = q;
          }
        }
        C[i][p] = C[i - 1][bestQ] + w;
        before[i][p] = bestQ;
      }
    }
  }

  int p = 0;
  for (int q = 1; q < 4; q++) {
    if (C[n - 1][q] > C[n - 1][p]) {
      p = q;
    }
  }
  for (int i = n - 1; i >= 0; i--) {
    choice[i] = p;
    p = before[i][p];
  }
}

void draw() {
  background(255);
  textAlign(CENTER, CENTER);
  textSize(18);
  for (int c = 0; c < n; c++) {
    for (int r = 0; r < 3; r++) {
      float x = 60 + c * 60;
      float y = 80 + r * 70;
      stroke(150);
      fill(255);
      rect(x - 30, y - 35, 60, 70);
      if (pat[choice[c]][r] == 1) {
        noStroke();
        fill(90, 90, 100);
        ellipse(x, y, 50, 44);
        fill(255);
      } else {
        fill(0);
      }
      text(val[r][c], x, y);
    }
  }
}
