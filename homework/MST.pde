int n = 6;
int m = 9;
int[][] edge = {
  {0, 1, 4},
  {0, 2, 3},
  {1, 2, 2},
  {1, 3, 5},
  {2, 3, 7},
  {2, 4, 8},
  {3, 4, 6},
  {3, 5, 9},
  {4, 5, 1}
};
float[] px = {60, 200, 130, 280, 200, 340};
float[] py = {100, 60, 220, 160, 320, 260};
boolean[] kruskal = new boolean[m];
boolean[] prim = new boolean[m];

void setup() {
  size(840, 400);

  int[] order = new int[m];
  for (int i = 0; i < m; i++) {
    order[i] = i;
  }
  for (int i = 0; i < m - 1; i++) {
    for (int j = 0; j < m - 1 - i; j++) {
      if (edge[order[j]][2] > edge[order[j + 1]][2]) {
        int temp = order[j];
        order[j] = order[j + 1];
        order[j + 1] = temp;
      }
    }
  }
  int[] group = new int[n];
  for (int i = 0; i < n; i++) {
    group[i] = i;
  }
  for (int k = 0; k < m; k++) {
    int e = order[k];
    int a = group[edge[e][0]];
    int b = group[edge[e][1]];
    if (a != b) {
      kruskal[e] = true;
      for (int v = 0; v < n; v++) {
        if (group[v] == b) {
          group[v] = a;
        }
      }
    }
  }

  boolean[] inTree = new boolean[n];
  inTree[0] = true;
  for (int step = 1; step < n; step++) {
    int best = -1;
    for (int e = 0; e < m; e++) {
      int u = edge[e][0];
      int v = edge[e][1];
      if (inTree[u] != inTree[v]) {
        if (best == -1 || edge[e][2] < edge[best][2]) {
          best = e;
        }
      }
    }
    prim[best] = true;
    inTree[edge[best][0]] = true;
    inTree[edge[best][1]] = true;
  }
}

void draw() {
  background(255);
  drawGraph(0, kruskal);
  drawGraph(420, prim);
  fill(0);
  textAlign(CENTER, CENTER);
  textSize(20);
  text("Kruskal", 200, 370);
  text("Prim", 620, 370);
}

void drawGraph(float ox, boolean[] pick) {
  textAlign(CENTER, CENTER);
  textSize(16);
  for (int e = 0; e < m; e++) {
    float x1 = ox + px[edge[e][0]];
    float y1 = py[edge[e][0]];
    float x2 = ox + px[edge[e][1]];
    float y2 = py[edge[e][1]];
    if (pick[e]) {
      stroke(220, 50, 50);
      strokeWeight(5);
    } else {
      stroke(190);
      strokeWeight(1);
    }
    line(x1, y1, x2, y2);
    noStroke();
    fill(255);
    ellipse((x1 + x2) / 2, (y1 + y2) / 2, 24, 24);
    fill(0);
    text(edge[e][2], (x1 + x2) / 2, (y1 + y2) / 2);
  }
  for (int i = 0; i < n; i++) {
    noStroke();
    fill(60, 60, 90);
    ellipse(ox + px[i], py[i], 36, 36);
    fill(255);
    text(i, ox + px[i], py[i]);
  }
}
