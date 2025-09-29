// ===== Leaf buddies (uniform code style) =====

// 전역 변수 색상값 선언
color global_green = #50C878;

// 위치 / 속도 / 스케일
float x1, y1, vx1, vy1, s1;
float x2, y2, vx2, vy2, s2;

// 캐릭터 색상
color c1, c2;

void setup() {
  size(600, 400);
  frameRate(60);

  // 서로 다른 크기·방향
  s1 = 1.0;  x1 = 150; y1 = 120; vx1 = 3.2;  vy1 = -2.4;
  s2 = 0.8;  x2 = 450; y2 = 280; vx2 = -2.4; vy2 = 3.6;

  // 초기 색
  c1 = global_green;
  c2 = global_green;
}

void draw() {
  // 배경색상_학수번호
  background(#20140832);

  // 위치 업데이트
  x1 += vx1;  y1 += vy1;
  x2 += vx2;  y2 += vy2;

  // --- 캐릭터 1 충돌/반사 ---
  boolean hit1 = false;
  if (x1 - 80 * s1 <= 0){
    x1 = 80 * s1;           vx1 *= -1; hit1 = true; 
  }
  if (x1 + 80 * s1 >= width){
    x1 = width - 80 * s1;   vx1 *= -1; hit1 = true; 
  }
  if (y1 - 29 * s1 <= 0){ 
    y1 = 29 * s1;
    vy1 *= -1; 
    hit1 = true; 
  }
  if (y1 + 60 * s1 >= height){ 
    y1 = height - 60 * s1; 
    vy1 *= -1; 
    hit1 = true; 
  }
  if (hit1) c1 = randomColor();

  // --- 캐릭터 2 충돌/반사 ---
  boolean hit2 = false;
  if (x2 - 80 * s2 <= 0)       { x2 = 80 * s2;           vx2 *= -1; hit2 = true; }
  if (x2 + 80 * s2 >= width)   { x2 = width - 80 * s2;   vx2 *= -1; hit2 = true; }
  if (y2 - 29 * s2 <= 0)       { y2 = 29 * s2;           vy2 *= -1; hit2 = true; }
  if (y2 + 60 * s2 >= height)  { y2 = height - 60 * s2;  vy2 *= -1; hit2 = true; }
  if (hit2) c2 = randomColor();

  // 그리기
  leafBuddy(x1, y1, s1, c1);
  leafBuddy(x2, y2, s2, c2);
}

// 중심 (x, y), 스케일 s, 색상 col
void leafBuddy(float x, float y, float s, color col) {
  // 잎 두 장
  noStroke();
  fill(col);
  ellipse(x - 40 * s, y - 10 * s, 80 * s, 38 * s);  // 왼쪽 잎
  ellipse(x + 40 * s, y - 10 * s, 80 * s, 38 * s);  // 오른쪽 잎

  // 줄기
  stroke(col);
  strokeWeight(10 * s);
  line(x, y + 60 * s, x, y - 20 * s);
}

// 랜덤 색상
color randomColor() {
  return color(random(90, 255), random(80, 255), random(100, 255));
}
