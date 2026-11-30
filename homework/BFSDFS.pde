int n = 7;
int[][] adj = new int[n][n];
int[][] e = { {0, 1}, {0, 2}, {1, 3}, {1, 4}, {2, 5}, {2, 6}, {4, 5} };
float[] px = {200, 110, 290, 60, 160, 250, 340};
float[] py = {60, 160, 160, 280, 280, 280, 280};

int[] bfsOrder = new int[n];
int[] dfsOrder = new int[n];
boolean[] dfsVisited = new boolean[n];
int dfsCount = 0;

void setup() {
  size(840, 380);

  for (int i = 0; i < e.length; i++) {
    adj[e[i][0]][e[i][1]] = 1;
    adj[e[i][1]][e[i][0]] = 1;
  }

  boolean[] visited = new boolean[n];
  int[] queue = new int[n];
  int head = 0;
  int tail = 0;
  int count = 0;
  queue[tail] = 0;
  tail++;
  visited[0] = true;
  while (head < tail) {
    int v = queue[head];
    head++;
    count++;
    bfsOrder[v] = count;
    for (int u = 0; u < n; u++) {
      if (adj[v][u] == 1 && visited[u] == false) {
        visited[u] = true;
        queue[tail] = u;
        tail++;
      }
    }
  }

  dfs(0);
}

void dfs(int v) {
  dfsVisited[v] = true;
  dfsCount++;
  dfsOrder[v] = dfsCount;
  for (int u = 0; u < n; u++) {
    if (adj[v][u] == 1 && dfsVisited[u] == false) {
      dfs(u);
    }
  }
}

void draw() {
  background(255);
  int shown = (frameCount / 40) % (n + 3);
  if (shown > n) {
    shown = n;
  }
  drawGraph(0, bfsOrder, shown);
  drawGraph(420, dfsOrder, shown);
  fill(0);
  textAlign(CENTER, CENTER);
  textSize(14);
  text("BFS", 200, 350);
  text("DFS", 620, 350);
}

void drawGraph(float ox, int[] order, int shown) {
  stroke(150);
  strokeWeight(2);
  for (int i = 0; i < e.length; i++) {
    line(ox + px[e[i][0]], py[e[i][0]], ox + px[e[i][1]], py[e[i][1]]);
  }
  noStroke();
  textAlign(CENTER, CENTER);
  textSize(18);
  for (int i = 0; i < n; i++) {
    if (order[i] > shown) {
      fill(210);
      ellipse(ox + px[i], py[i], 40, 40);
    } else {
      if (order[i] == shown) {
        fill(240, 150, 30);
      } else if (i == 0) {
        fill(220, 50, 50);
      } else {
        fill(60, 60, 90);
      }
      ellipse(ox + px[i], py[i], 40, 40);
      fill(255);
      text(order[i], ox + px[i], py[i]);
    }
  }
}
