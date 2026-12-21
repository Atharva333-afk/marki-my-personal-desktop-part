#include <ESP8266WiFi.h>
#include <ESP8266WebServer.h>
#include <Wire.h>
#include <Adafruit_GFX.h>
#include <Adafruit_SSD1306.h>
#include <time.h>

// marki ESP8266 OLED desk companion draft.
// verify the board, OLED, and power wiring before treating this as a final build.

#define SCREEN_WIDTH 128
#define SCREEN_HEIGHT 64

Adafruit_SSD1306 oled(SCREEN_WIDTH, SCREEN_HEIGHT, &Wire, -1);
ESP8266WebServer server(80);

const char* apName = "DeskCompanion";
const char* apPassword = "CHANGE_ME_BEFORE_UPLOAD";

enum Mode { CLOCK, TASKS, FOCUS, IDLE, STATUS, MESSAGE };
Mode mode = CLOCK;
String task = "Study for calculus";
String statusText = "ACTIVE";
String message = "Hello from phone!";
int completed = 0;
int total = 5;
unsigned long clockBaseMillis = 0;
time_t clockBaseEpoch = 0;
bool clockSet = false;
unsigned long focusRemaining = 25UL * 60UL;
unsigned long focusTick = 0;
bool focusRunning = false;
unsigned long lastDraw = 0;

String page() {
  String h = F("<!doctype html><html><head><meta name='viewport' content='width=device-width,initial-scale=1'><meta charset='utf-8'><title>Desk Companion</title><style>body{font:16px system-ui;background:#101820;color:#eef;margin:0;padding:22px;max-width:520px}h1{font-size:24px}button,input,select{font:inherit;border-radius:9px;padding:11px;margin:5px 3px;border:1px solid #607080}button{background:#174f59;color:white;cursor:pointer}input,select{background:#253340;color:white;max-width:95%}section{padding:12px 0;border-bottom:1px solid #35434b}.modes{display:grid;grid-template-columns:repeat(3,1fr)}.modes button{font-size:14px}small{color:#abb}</style></head><body><h1>Desk Companion</h1><small>ESP8266 OLED remote</small><section><b>Modes</b><div class='modes'>");
  const char* names[] = {"Clock", "Tasks", "Focus", "Idle", "Status", "Text"};
  for (int i = 0; i < 6; i++) {
    h += "<button onclick=\"send('mode','" + String(i) + "')\">" + names[i] + "</button>";
  }
  h += F("</div></section><section><b>Clock</b><p><button onclick='setClock()'>Sync from phone</button></p><small>Sync again after restarting ESP</small></section>");
  h += F("<section><b>Task</b><p><input id='task' maxlength='90' placeholder='Current task'></p><p><input id='done' type='number' min='0' max='99' value='0' style='width:65px'> of <input id='total' type='number' min='1' max='99' value='5' style='width:65px'></p><button onclick='setTask()'>Save task</button></section>");
  h += F("<section><b>Focus timer</b><p><input id='minutes' type='number' min='1' max='240' value='25' style='width:75px'> minutes</p><button onclick='send(\"focus\",\"start\")'>Start</button><button onclick='send(\"focus\",\"pause\")'>Pause</button><button onclick='setFocus()'>Reset duration</button></section>");
  h += F("<section><b>Status</b><p><select id='status'><option>ACTIVE</option><option>AWAY</option><option>BUSY</option></select></p><button onclick='send(\"status\",document.getElementById(\"status\").value)'>Update</button></section>");
  h += F("<section><b>Custom message</b><p><input id='message' maxlength='90' placeholder='Write something'></p><button onclick='send(\"message\",document.getElementById(\"message\").value)'>Show on OLED</button></section>");
  h += F("<p id='result'></p><script>async function send(k,v){try{let r=await fetch('/set?'+encodeURIComponent(k)+'='+encodeURIComponent(v));document.getElementById('result').textContent=await r.text()}catch(e){document.getElementById('result').textContent='Connection failed'}}function setClock(){send('clock',Math.floor(Date.now()/1000)-new Date().getTimezoneOffset()*60)}function setTask(){let t=document.getElementById('task').value,d=document.getElementById('done').value,n=document.getElementById('total').value;send('task',t).then(()=>send('progress',d+','+n))}function setFocus(){send('minutes',document.getElementById('minutes').value)}</script></body></html>");
  return h;
}

void handleSet() {
  if (server.hasArg("mode")) {
    int value = server.arg("mode").toInt();
    if (value >= 0 && value <= 5) mode = (Mode)value;
  }
  if (server.hasArg("task")) {
    task = server.arg("task").substring(0, 90);
    mode = TASKS;
  }
  if (server.hasArg("progress")) {
    String progress = server.arg("progress");
    int comma = progress.indexOf(',');
    if (comma >= 0) {
      completed = constrain(progress.substring(0, comma).toInt(), 0, 99);
      total = constrain(progress.substring(comma + 1).toInt(), 1, 99);
    }
  }
  if (server.hasArg("status")) {
    String value = server.arg("status");
    if (value == "ACTIVE" || value == "AWAY" || value == "BUSY") {
      statusText = value;
      mode = STATUS;
    }
  }
  if (server.hasArg("message")) {
    message = server.arg("message").substring(0, 90);
    mode = MESSAGE;
  }
  if (server.hasArg("clock")) {
    clockBaseEpoch = (time_t)strtoul(server.arg("clock").c_str(), nullptr, 10);
    clockBaseMillis = millis();
    clockSet = true;
    mode = CLOCK;
  }
  if (server.hasArg("minutes")) {
    int minutes = constrain(server.arg("minutes").toInt(), 1, 240);
    focusRemaining = (unsigned long)minutes * 60UL;
    focusRunning = false;
    mode = FOCUS;
  }
  if (server.hasArg("focus")) {
    String action = server.arg("focus");
    if (action == "start") {
      focusRunning = true;
      focusTick = millis();
    } else if (action == "pause") {
      focusRunning = false;
    }
    mode = FOCUS;
  }
  server.send(200, "text/plain", "Saved!");
}

void lineWrap(String text, int y, int maxLines = 4) {
  text.replace("\r", " ");
  text.replace("\n", " ");
  for (int i = 0; i < maxLines && text.length(); i++) {
    oled.setCursor(0, y + i * 11);
    oled.println(text.substring(0, 21));
    text.remove(0, min((int)text.length(), 21));
  }
}

void draw() {
  oled.clearDisplay();
  oled.setTextColor(SSD1306_WHITE);
  oled.setTextSize(1);
  oled.setCursor(0, 0);

  switch (mode) {
    case CLOCK: {
      oled.println("CLOCK / DATE");
      oled.drawLine(0, 12, 127, 12, SSD1306_WHITE);
      if (!clockSet) {
        oled.setCursor(0, 25);
        oled.println("Tap Sync from phone");
        break;
      }
      time_t now = clockBaseEpoch + (time_t)((millis() - clockBaseMillis) / 1000UL);
      struct tm* currentTime = gmtime(&now);
      char buffer[25];
      strftime(buffer, sizeof(buffer), "%I:%M:%S %p", currentTime);
      oled.setCursor(12, 27);
      oled.println(buffer);
      strftime(buffer, sizeof(buffer), "%a %b %d %Y", currentTime);
      oled.setCursor(0, 50);
      oled.println(buffer);
      break;
    }
    case TASKS:
      oled.println("CURRENT TASK");
      oled.drawLine(0, 12, 127, 12, SSD1306_WHITE);
      lineWrap(task, 19, 3);
      oled.setCursor(0, 55);
      oled.print(completed);
      oled.print(" / ");
      oled.print(total);
      oled.print(" done");
      break;
    case FOCUS: {
      oled.println("FOCUS TIMER");
      oled.setTextSize(2);
      oled.setCursor(22, 24);
      char buffer[12];
      snprintf(buffer, sizeof(buffer), "%02lu:%02lu", focusRemaining / 60UL, focusRemaining % 60UL);
      oled.println(buffer);
      oled.setTextSize(1);
      oled.setCursor(0, 53);
      oled.println(focusRunning ? "FOCUSING..." : (focusRemaining == 0 ? "DONE!" : "PAUSED / READY"));
      break;
    }
    case IDLE: {
      oled.println("DESK BUDDY");
      bool blink = ((millis() / 2600UL) % 5 == 0);
      oled.setTextSize(2);
      oled.setCursor(25, 22);
      oled.println(blink ? "-  -" : "o  o");
      oled.setCursor(43, 43);
      oled.println("w");
      break;
    }
    case STATUS:
      oled.println("CURRENT STATUS");
      oled.setTextSize(2);
      oled.setCursor(5, 27);
      oled.println(statusText);
      break;
    case MESSAGE:
      oled.println("MESSAGE");
      oled.drawLine(0, 12, 127, 12, SSD1306_WHITE);
      lineWrap(message, 19, 4);
      break;
  }

  oled.display();
}

void setup() {
  Serial.begin(115200);
  Wire.begin(D2, D1);

  if (!oled.begin(SSD1306_SWITCHCAPVCC, 0x3C)) {
    Serial.println("OLED not found");
    while (true) delay(1000);
  }

  oled.clearDisplay();
  oled.setTextColor(SSD1306_WHITE);
  oled.setCursor(0, 0);
  oled.println("Starting...");
  oled.display();

  WiFi.mode(WIFI_AP);
  WiFi.softAP(apName, apPassword);
  server.on("/", HTTP_GET, []() { server.send(200, "text/html", page()); });
  server.on("/set", HTTP_GET, handleSet);
  server.begin();
  Serial.print("Remote: http://");
  Serial.println(WiFi.softAPIP());
}

void loop() {
  server.handleClient();

  if (focusRunning) {
    unsigned long now = millis();
    unsigned long seconds = (now - focusTick) / 1000UL;
    if (seconds) {
      focusTick += seconds * 1000UL;
      if (seconds >= focusRemaining) {
        focusRemaining = 0;
        focusRunning = false;
      } else {
        focusRemaining -= seconds;
      }
    }
  }

  if (millis() - lastDraw >= 250) {
    lastDraw = millis();
    draw();
  }
}
