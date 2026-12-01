// Author :- Ashish ( ashish_y_794 )
// Website : https://www.oledanimationmaker.com/

// ---------------------------------------------------------------------------
// Marki add-ons: Wi-Fi control page, starting// Author :- Ashish ( ashish_y_794 )
// Website : https://www.oledanimationmaker.com/

// ---------------------------------------------------------------------------
// Marki add-ons: Wi-Fi control page, status LED, and buzzer effects
// Author :- Ashish ( ashish_y_794 )
// Website : https://www.oledanimationmaker.com/

// ---------------------------------------------------------------------------
// Marki add-ons: Wi-Fi control page, status LED, and buzzer effects
// Author :- Ashish ( ashish_y_794 )
// Website : https://www.oledanimationmaker.com/

// ---------------------------------------------------------------------------
// Marki add-ons: Wi-Fi control page, status LED, and buzzer effects

// Author :- Ashish ( ashish_y_794 )
// Websi// Author :- Ashish ( ashish_y_794 )
// Website : https://www.oledanimationmaker.com/

// ---------------------------------------------------------------------------
// Marki add-ons: Wi-Fi control page, status LED, and buzzer effects
// ---------------------------------------------------------------------------
#include <WiFi.h>
#include "secrets.h"
#include <WebServer.h>

#define LED_PIN     18.  // status LED, through a 220 ohm resistor
#define BUZZER_PIN  19.  // passive buzzer / piezo

// Wi-Fi access point settings. Marki creates its own network, no router needed.
// Password must be 8+ characters, or set it to "" for an open network.
const char* MARKI_WIFI_SSID     = MARKI_LEGACY_AP_SSID;
const char* MARKI_WIFI_PASSWORD = MARKI_LEGACY_AP_PASSWORD;

WebServer server(80);

void playBootAnimation(); // defined further down, after the frame data

enum MarkiStatus { STATUS_IDLE, STATUS_ACTIVE, STATUS_BUSY, STATUS_AWAY };
volatile MarkiStatus currentStatus = STATUS_IDLE;

unsigned long ledLastToggle = 0;
bool ledBlinkState = false;

// What the OLED is currently showing, controlled from the web remote.
enum DisplayMode { MODE_HOME, MODE_MESSAGE };
volatile DisplayMode currentMode = MODE_HOME;
String customMessage = "Hi!";
bool screenDirty = true;         // true = the message screen needs a redraw
unsigned long lastHomeDraw = 0;  // shared with loop() so handlers can force a refresh

// ---- buzzer helpers ---------------------------------------------------------
void buzzBeep() {
      tone(BUZZER_PIN, 1800, 120);
}

void buzzAlarm() {
      int notes[] = {1500, 1900, 1500, 1900};
        for (int i = 0; i < 4; i++) {
                tone(BUZZER_PIN, notes[i], 150);
                    delay(170);
        }
          noTone(BUZZER_PIN);
    }
for (size_t i = 0; i < in.length(); i++) {
          char c = in[i];
              if (c == '"' || c == '\\') out += '\\';
                if (c == '\n') { out += "\\n"; continue; }
                out += c;
}
  return out;
}

// ---- web controller page -----------------------------------------------------
String buildControllerPage() {
        String page = F(
                "<!DOCTYPE html><html><head><meta name='viewport' content='width=device-width,initial-scale=1'>"
                    "<title>Marki</title><style>"
                        "body{background:#0b0d17;color:#eaeaf5;font-family:sans-serif;text-align:center;padding:20px;}"
                            "h1{color:#7cf7ff;margin-bottom:0;}"
                                "button.btn{display:inline-block;margin:6px;padding:12px 18px;border-radius:10px;"
                                    "background:#1b1f33;color:#eaeaf5;font-weight:bold;border:1px solid #3a3f66;font-size:14px;}"
                                        "button.btn:active{background:#3a3f66;}"
                                            ".party{background:#ff2fa0;color:#fff;}"
                                                ".statusline{margin-top:4px;font-size:14px;color:#9aa0c7;}"
                                                    "#statusBox{margin:14px auto;padding:10px;max-width:280px;border-radius:10px;"
                                                        "background:#151a2e;border:1px solid #2c3254;font-size:13px;text-align:left;}"
                                                            "input[type=text]{width:70%;padding:8px;border-radius:8px;border:1px solid #3a3f66;"
                                                                "background:#12152a;color:#eaeaf5;}"
                                                                    "</style></head><body>"
                                                                        "<h1>MARKI</h1><p class='statusline'>local Wi-Fi remote</p>"
                                                                            "<div id='statusBox'>loading status...</div>"

                                                                                "<h3>Show on screen</h3>"
                                                                                    "<input type='text' id='msgInput' maxlength='120' placeholder='Type a message'>"
                                                                                        "<br>"
                                                                                            "<button class='btn' onclick='sendMessage()'>Show on screen</button>"
                                                                                                "<button class='btn' onclick='go(\"/mode/home\")'>Back to home face</button>"

                                                                                                    "<h3>LED</h3>"
                                                                                                        "<button class='btn' onclick='go(\"/led/on\")'>On</button>"
                                                                                                            "<button class='btn' onclick='go(\"/led/off\")'>Off</button>"

                                                                                                                "<h3>Buzzer</h3>"
                                                                                                                    "<button class='btn' onclick='go(\"/buzzer/beep\")'>Beep</button>"
                                                                                                                        "<button class='btn' onclick='go(\"/buzzer/alarm\")'>Alarm</button>"

                                                                                                                            "<h3>Status</h3>"
                                                                                                                                "<button class='btn' onclick='go(\"/status/idle\")'>Idle</button>"
                                                                                                                                    "<button class='btn' onclick='go(\"/status/active\")'>Active</button>"
                                                                                                                                        "<button class='btn' onclick='go(\"/status/busy\")'>Busy</button>"
                                                                                                                                            "<button class='btn' onclick='go(\"/status/away\")'>Away</button>"

                                                                                                                                                "<h3>Play</h3>"
                                                                                                                                                    "<button class='btn party' onclick='go(\"/party\")'>Light + sound party</button>"
                                                                                                                                                        "<button class='btn' onclick='go(\"/play/boot\")'>Replay boot animation (~13s)</button>"

                                                                                                                                                            "<script>"
                                                                                                                                                                "function go(u){fetch(u).then(refreshStatus);}"
                                                                                                                                                                    "function sendMessage(){"
                                                                                                                                                                          "var v=document.getElementById('msgInput').value;"
                                                                                                                                                                                "go('/message?text='+encodeURIComponent(v));"
                                                                                                                                                                                    "}"
                                                                                                                                                                                        "function refreshStatus(){"
                                                                                                                                                                                              "fetch('/api/status').then(function(r){return r.json();}).then(function(d){"
                                                                                                                                                                                                  "document.getElementById('statusBox').innerHTML="
                                                                                                                                                                                                          "'Mode: '+d.mode+'<br>Status: '+d.status+'<br>Message: '+d.message;"
                                                                                                                                                                                                            "});"
                                                                                                                                                                                                          "}"
                                                                                                                                                                                                          "refreshStatus();"
                                                                                                                                                                                                          "setInterval(refreshStatus,3000);"
                                                                                                                                                                                                          "</script>"
                                                                                                                                                                                                          "</body></html>");
                                                                                                                                                                                                        return page;
}

void redirectHome() {
        server.sendHeader("Location", "/");
          server.send(303);
}

void handleRoot().         { server.send(200, "text/html", buildControllerPage()); }
void handleLedOn()         { currentStatus = STATUS_ACTIVE; redirectHome(); }
void handleLedOff().       { currentStatus = STATUS_IDLE;   redirectHome(); }
void handleBuzzBeep().     { buzzBeep();  redirectHome(); }
void handleBuzzAlarm().    { buzzAlarm(); redirectHome(); }
void handleStatusIdle().   { currentStatus = STATUS_IDLE;   redirectHome(); }
void handleStatusActive()  { currentStatus = STATUS_ACTIVE; redirectHome(); }
void handleStatusBusy()    { currentStatus = STATUS_BUSY;   redirectHome(); }
void handleStatusAway()    { currentStatus = STATUS_AWAY;   redirectHome(); }

void handleMessage() {
        if (server.hasArg("text")) {
                customMessage = server.arg("text");
        }
          currentMode = MODE_MESSAGE;
            screenDirty = true;
              redirectHome();
      }

      void handleModeHome() {
              currentMode = MODE_HOME;
                lastHomeDraw = 0; // force an immediate redraw on the next loop() pass
                  redirectHome();
      }

      void handlePlayBoot() {
              playBootAnimation(); // blocks for ~13s (198 frames at ~67ms each)
                screenDirty = true;  // in case MODE_MESSAGE was active before this
                  lastHomeDraw = 0;    // in case MODE_HOME was active before this
                    redirectHome();
      }

      void handleApiStatus() {
              String json = "{";
                json += "\"status\":\"" + String(statusName(currentStatus)) + "\",";
                  json += "\"mode\":\"" + String(currentMode == MODE_HOME ? "HOME" : "MESSAGE") + "\",";
                   
        }
})"
        )
    // ---- status LED, updated every loop() pass without blocking anything -------
    void updateStatusLed() {
          unsigned long now = millis();
            switch (currentStatus) {
                    case STATUS_IDLE:
                          digitalWrite(LED_PIN, LOW);
                                break;


                                    case STATUS_ACTIVE:
                                          digitalWrite(LED_PIN, HIGH);
                                                break;
                                                    case STATUS_BUSY: // fast blink
                                                          if (now - ledLastToggle >= 150) {
                                                                    ledLastToggle = now;
                                                                            ledBlinkState = !ledBlinkState;
                                                                                    digitalWrite(LED_PIN, ledBlinkState);
                                                          }
                                                                break;
                                                                    case STATUS_AWAY: // slow blink
                                                                          if (now - ledLastToggle >= 800) {
                                                                                    ledLastToggle = now;
                                                                                            ledBlinkState = !ledBlinkState;
                                                                                                    digitalWrite(LED_PIN, ledBlinkState);
                                                                          }
                                                                                break;
                                                                        }
                                                                    }

                                                                    const char* statusName(MarkiStatus s) {
                                                                          switch (s) {
                                                                                case STATUS_ACTIVE: return "ACTIVE";
                                                                                    case STATUS_BUSY:   return "BUSY";
                                                                                        case STATUS_AWAY:   return "AWAY";
                                                                                            default:            return "IDLE";
                                                                          }
                                                                        }

                                                                        // ---- OLED screens shown while Wi-Fi starts up -------------------------------
                                                                        void drawWifiStartupScreen() {
                                                                              display.clearDisplay();
                                                                                display.setTextColor(SSD1306_WHITE);
                                                                                  display.setTextSize(1);
                                                                                    display.setCursor(0, 10);
                                                                                      display.println(F("Starting Wi-Fi..."));
                                                                                        display.println();
                                                                                          display.print(F("Network: "));
                                                                                          
                                                          }
        }
}


