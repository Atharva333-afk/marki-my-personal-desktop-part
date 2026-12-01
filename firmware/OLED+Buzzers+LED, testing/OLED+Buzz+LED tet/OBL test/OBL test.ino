#include <Arduino.h>
#include "secrets.h"
#include <WiFi.h>
#include <WebServer.h>
#include <Wire.h>
#include <Adafruit_GFX.h>
#include <Adafruit_SSD1306.h>


// Marki hardware

const int LED_PIN = 18;
const int BUZZER_PIN = 19;

const int t int SCL_int SCREEN_WIDTH = 128;
const int SCREEN_HEIGHT = 64;

const char* WIFI_NAME = MARKI_OBL_AP_SSID;
const char* WIFI_PASSWORD = MARKI_OBL_AP_PASSWORD;


Adafruit_SSD1306 display(
      SCREEN_WIDTH,
        SCREEN_HEIGHT,
          &Wire,
            -1
);

WebServer server(80);


bool oledReady = false;
bool ledOn = false;

uint8_t oledAddress = 0;

unsigned long lastScreenUpdate = 0;
unsigned long lastHeartbeat = 0;

int beepCount = 0;
int blinkCount = 0;


const char* brainrot[] = {
      "ESP32 locked in",
        "OLED got aura",
          "wifi has motion",
            "GPIO is cooking",
              "buzzer crashout",
                "marki final boss",
                  "absolute cinema",
                    "hardware rizz",
                      "bro became router",
                        "firmware maxxing",
                          "I2C locked in",
                            "LED has motion"
};

const int brainrotCount =
  sizeof(brainrot) / sizeof(brainrot[0]);


  bool i2cDeviceExists(uint8_t address) {
      Wire.beginTransmission(address);

        return Wire.endTransmission() == 0;
  }


  bool findOLED() {
      if (i2cDeviceExists(0x3C)) {
            oledAddress = 0x3C;
                return true;
      }

        if (i2cDeviceExists(0x3D)) {
                oledAddress = 0x3D;
                    return true;
        }

          return false;
    }


    bool startOLED() {
          Wire.begin(SDA_PIN, SCL_PIN);

            Serial.println("Looking for OLED...");

              if (!findOLED()) {
                    Serial.println("OLED not found at 0x3C or 0x3D");
                        Serial.println("bro disappeared from the I2C bus");

                            return false;
              }

                if (!display.begin(
                            SSD1306_SWITCHCAPVCC,
                                    oledAddress
                )) {
                        Serial.println("SSD1306 failed to start");

                            return false;
                }

                  display.clearDisplay();
                    display.setTextColor(SSD1306_WHITE);
                      display.display();

                        Serial.print("OLED found at 0x");
                          Serial.println(oledAddress, HEX);

                            return true;
            }


            void showMessage(
                  const String& title,
                    const String& showMessage) {
                          if (!oledReady) {
                                return;
                          }

                            display.clearDisplay();
                              display.setTextSize(1);

                                display.setCursor(0, 0);
                                  display.println(title);

                                    display.drawLine(
                                            0,
                                                11,
                                                    127,
                                                        11,
                                                            SSD1306_WHITE
                                    );

                                      display.setCursor(0, 19);
                                        display.println(message);

                                          display.display();
                                }


                                void showBootScreen() {
                                      if (!oledReady) {
                                            return;
                                      }

                                        display.clearDisplay();

                                          display.setTextSize(2);
                                            display.setCursor(34, 8);
                                              display.println("MARKI");

                                                display.setTextSize(1);
                                                  display.setCursor(24, 35);
                                                    display.println("booting up...");

                                                      display.setCursor(13, 51);
                                                        display.println("bro is locked in");

                                                          display.display();

                                                            delay(1000);

                                    }


                                    void setLED(bool state) {
                                          digitalWrite(
                                                LED_PIN,
                                                    state ? HIGH : __LONG_WIDTH__  );

                                                      ledOn = state;
                                          }


                                          void blinkLED(
                                              int times,
                                                int delayTime
                                          ) {
                                              for (int i = 0; i < times; i++) {
                                                    setLED(true);

                                                        delay(delayTime);

                                                            setLED(false);

                                                                delay(delayTime);

                                                                    blinkCount++;
                                              }
                                            }


                                            void beep(
                                                  int frequency,
                                                    int duration
                                            ) {
                                                  tone(
                                                        BUZZER_PIN,
                                                            frequency,
                                                                duration
                                                  );

                                                    delay(duration);

                                                      noTone(BUZZER_PIN);

                                                        beepCount++;
                                                }


                                                void startupSound() {
                                                      beep(500, 90);
                                                        delay(40);

                                                          beep(700, 90);
                                                            delay(40);

                                                              beep(900, 140);
                                                }


                                                void successSound() {
                                                      beep(650, 70);
                                                        delay(30);

                                                          beep(850, 70);
                                                            delay(30);

                                                              beep(1100, 140);
                                                }


                                                void errorSound() {
                                                      beep(300, 180);

                                                        delay(70);

                                                          beep(200, 250);
                                                }


                                                void buzzerSweep() {
                                                      Serial.println("running buzzer sweep");

                                                        for (int frequency = 300;
                                                                   frequency <= 1500;
                                                                          frequency += 150) {

                                                                                tone(BUZZER_PIN, frequency);

                                                                                    delay(60);
                                                                          }

                                                                            noTone(BUZZER_PIN);

                                                                              beepCount++;

                                                                                Serial.println("buzzer survived");
                                                                        }


                                                                        void oledTest() {
                                                                              if (!oledReady) {
                                                                                    return;
                                                                              }

                                                                                Serial.println("testing OLED");

                                                                                  display.clearDisplay();

                                                                                    display.drawRect(
                                                                                            0,
                                                                                                0,
                                                                                                    128,
                                                                                                        64,
                                                                                                            SSD1306_WHITE
                                                                                    );

                                                                                      display.drawCircle(
                                                                                            64,
                                                                                                32,
                                                                                                    18,
                                                                                                        SSD1306_WHITE
                                                                                      );

                                                                                        display.drawLine(
                                                                                                0,
                                                                                                    0,
                                                                                                        127,
                                                                                                            63,
                                                                                                                SSD1306_WHITE
                                                                                        );

                                                                                          display.drawLine(
                                                                                                127,
                                                                                                    0,
                                                                                                        0,
                                                                                                            63,
                                                                                                                SSD1306_WHITE
                                                                                          );

                                                                                            display.display();

                                                                                              delay(700);

                                                                                                showMessage(
                                                                                                        "OLED TEST",
                                                                                                            "display has aura"
                                                                                                );

                                                                                                  delay(700);
                                                                                            }


                                                                                            bool startWiFi() {
                                                                                                  Serial.println();
                                                                                                    Serial.println("Starting Marki WiFi");

                                                                                                      WiFi.mode(WIFI_AP);

                                                                                                        bool started = WiFi.softAP(
                                                                                                                WIFI_NAME,
                                                                                                                    WIFI_PASSWORD
                                                                                                        );

                                                                                                          if (!started) {
                                                                                                                Serial.println("WiFi failed");
                                                                                                                    Serial.println("router arc cancelled");

                                                                                                                        return false;
                                                                                                          }

                                                                                                            Serial.print("Network: ");
                                                                                                              Serial.println(WIFI_NAME);

                                                                                                                Serial.print("IP: ");
                                                                                                                  Serial.println(WiFi.softAPIP());

                                                                                                                    Serial.println("bro became the router");

                                                                                                                      return true;
                                                                                                        }


                                                                                                        String randomBString randomBrainrot() {
                                                                                                              int index = random(
                                                                                                                    0,
                                                                                                                        brainrotCount
                                                                                                              );

                                                                                                                return String(
                                                                                                                        brainrot[index]
                                                                                                                );
                                                                                                            }


                                                                                                            void drawDashboard() String randomBrainrot() {
                                                                                                                  int index = random(
                                                                                                                        0,
                                                                                                                            brainrotCount
                                                                                                                  );

                                                                                                                    return String(
                                                                                                                            brainrot[index]
                                                                                                                    );
                                                                                                                }


                                                                                                                void drawDashboard() {
                                                                                                                      if (!oledReady) {
                                                                                                                            return;
                                                                                                                      }

                                                                                                                        display.clearDisplay();
                                                                                                                          display.setTextSize(1);

                                                                                                                            display.setCursor(0, 0);
                                                                                                                              display.println("MARKI");

                                                                                                                                display.drawLine(
                                                                                                                                        0,
                                                                                                                                            10,
                                                                                                                                                127,
                                                                                                                                                    10,
                                                                                                                                                        SSD1306_WHITE
                                                                                                                                );

                                                                                                                                  display.setCursor(0, 15);
                                                                                                                                    display.print("WiFi: ");
                                                                                                                                      display.println("ONLINE");

                                                                                                                                        display.setCursor(0, 26);
                                                                                                                                          display.print("LED: ");

                                                                                                                                            if (ledOn) {
                                                                                                                                                    display.println("ON");
                                                                                                                                            } else {
                                                                                                                                                    display.println("OFF");
                                                                                                                                            }

                                                                                                                                              display.setCursor(0, 37);
                                                                                                                                                display.print("Clients: ");
                                                                                                                                                  display.println(
                                                                                                                                                        WiFi.softAPgetStationNum()
                                                                                                                                                  );

                                                                                                                                                    display.setCursor(0, 48);
                                                                                                                                                      display.print("IP: ");
                                                                                                                                                        display.println(
                                                                                                                                                                WiFi.softAPIP()
                                                                                                                                                        );

                                                                                                                                                          display.setCursor(0, 57);

                                                                                                                                                            String message = randomBrainrot();

                                                                                                                                                              if (message.length() > 21) {
                                                                                                                                                                    message = message.substring(0, 21);
                                                                                                                                                              }

                                                                                                                                                                display.print(message);

                                                                                                                                                                  display.display();
                                                                                                                                                            }


                                                                                                                                                            void fullHardwareTest() {
                                                                                                                                                                  Serial.println();
                                                                                                                                                                    Serial.println("starting full Marki test");

                                                                                                                                                                      showMessage(
                                                                                                                                                                            "MARKI TEST",
                                                                                                                                                                                "testing LED"
                                                                                                                                                                      );

                                                                                                                                                                        Serial.println("LED test");

                                                                                                                                                                          blinkLED(
                                                                                                                                                                                3,
                                                                                                                                                                                    120
                                                                                                                                                                          );


                                                                                                                                                                            showMessage(
                                                                                                                                                                                    "MARKI TEST",
                                                                                                                                                                                        "testing buzzer"
                                                                                                                                                                            );

                                                                                                                                                                              Serial.println("buzzer test");

                                                                                                                                                                                beep(450, 90);
                                                                                                                                                                                  beep(700, 90);
                                                                                                                                                                                    beep(950, 120);


                                                                                                                                                                                      showMessage(
                                                                                                                                                                                            "MARKI TEST",
                                                                                                                                                                                                "testing OLED"
                                                                                                                                                                                      );

                                                                                                                                                                                        oledTest();


                                                                                                                                                                                          showMessage(
                                                                                                                                                                                                "MARKI TEST",
                                                                                                                                                                                                    "wifi is cooking"
                                                                                                                                                                                          );

                                                                                                                                                                                            Serial.print("WiFi IP: ");
                                                                                                                                                                                              Serial.println(
                                                                                                                                                                                                    WiFi.softAPIP()
                                                                                                                                                                                              );

                                                                                                                                                                                                delay(500);


                                                                                                                                                                                                  showMessage(
                                                                                                                                                                                                        "TEST COMPLETE",
                                                                                                                                                                                                            "absolute cinema"
                                                                                                                                                                                                  );

                                                                                                                                                                                                    successSound();

                                                                                                                                                                                                      blinkLED(
                                                                                                                                                                                                            2,
                                                                                                                                                                                                                70
                                                                                                                                                                                                      );

                                                                                                                                                                                                        delay(700);

                                                                                                                                                                                                          drawDashboard();

                                                                                                                                                                                                            Serial.println("full test finished");
                                                                                                                                                                                                    }


                                                                                                                                                                                                    String makeWebPage() {
                                                                                                                                                                                                          String page;

                                                                                                                                                                                                            page.reserve(1500);

                                                                                                                                                                                                              page += "<!DOCTYPE html>";
                                                                                                                                                                                                                page += "<html>";

                                                                                                                                                                                                                  page += "<head>";

                                                                                                                                                                                                                    page += "<meta name='viewport' content='width=device-width,initial-scale=1'>";
                                                                                                                                                                                                                      page += "<title>Marki</title>";

                                                                                                                                                                                                                        page += "<style>";
                                                                                                                                                                                                                          page += "body{font-family:Arial;text-align:center;background:#111;color:white;margin:40px 15px;}";
                                                                                                                                                                                                                            page += "button{font-size:18px;padding:14px 22px;margin:7px;border:0;border-radius:8px;cursor:pointer;}";
                                                                                                                                                                                                                              page += ".card{max-width:500px;margin:auto;padding:20px;background:#1d1d1d;border-radius:12px;}";
                                                                                                                                                                                                                                page += "</style>";

                                                                                                                                                                                                                                  page += "</head>";

                                                                                                                                                                                                                                    page += "<body>";

                                                                                                                                                                                                                                      page += "<div class='card'>";

                                                                                                                                                                                                                                        page += "<h1>Marki</h1>";

                                                                                                                                                                                                                                          page += "<p>";
                                                                                                                                                                                                                                            page += "ESP32 hardware controller";
                                                                                                                                                                                                                                              page += "</p>";

                                                                                                                                                                                                                                                page += "<a href='/led/on'>";
                                                                                                                                                                                                                                                  page += "<button>LED ON</button>";
                                                                                                                                                                                                                                                    page += "</a>";

                                                                                                                                                                                                                                                      page += "<a href='/led/off'>";
                                                                                                                                                                                                                                                        page += "<button>LED OFF</button>";
                                                                                                                                                                                                                                                          page += "</a>";

                                                                                                                                                                                                                                                            page += "<br>";

                                                                                                                                                                                                                                                              page += "<a href='/beep'>";
                                                                                                                                                                                                                                                                page += "<button>BUZZER</button>";
                                                                                                                                                                                                                                                                  page += "</a>";

                                                                                                                                                                                                                                                                    page += "<a href='/sweep'>";
                                                                                                                                                                                                                                                                      page += "<button>SWEEP</button>";
                                                                                                                                                                                                                                                                        page += "</a>";

                                                                                                                                                                                                                                                                          page += "<br>";

                                                                                                                                                                                                                                                                            page += "<a href='/test'>";
                                                                                                                                                                                                                                                                              page += "<button>FULL TEST</button>";
                                                                                                                                                                                                                                                                                page += "</a>";

                                                                                                                                                                                                                                                                                  page += "<p>LED: ";

                                                                                                                                                                                                                                                                                    if (ledOn) {
                                                                                                                                                                                                                                                                                            page += "ON";
                                                                                                                                                                                                                                                                                    } else {
                                                                                                                                                                                                                                                                                            page += "OFF";
                                                                                                                                                                                                                                                                                    }

                                                                                                                                                                                                                                                                                      page += "</p>";

                                                                                                                                                                                                                                                                                        page += "<p>Beeps: ";
                                                                                                                                                                                                                                                                                          page += String(beepCount);
                                                                                                                                                                                                                                                                                            page += "</p>";

                                                                                                                                                                                                                                                                                              page += "<p>Blinks: ";
                                                                                                                                                                                                                                                                                                page += String(blinkCount);
                                                                                                                                                                                                                                                                                                  page += "</p>";

                                                                                                                                                                                                                                                                                                    page += "<p>Clients: ";
                                                                                                                                                                                                                                                                                                      page += String(
                                                                                                                                                                                                                                                                                                            WiFi.softAPgetStationNum()
                                                                                                                                                                                                                                                                                                      );
                                                                                                                                                                                                                                                                                                        page += "</p>";

                                                                                                                                                                                                                                                                                                          page += "<p>";
                                                                                                                                                                                                                                                                                                            page += randomBrainrot();
                                                                                                                                                                                                                                                                                                              page += "</p>";

                                                                                                                                                                                                                                                                                                                page += "</div>";

                                                                                                                                                                                                                                                                                                                  page += "</body>";
                                                                                                                                                                                                                                                                                                                    page += "</html>";

                                                                                                                                                                                                                                                                                                                      return page;
                                                                                                                                                                                                                                                                                                                      }


                                                                                                                                                                                                                                                                                                                      void goHome() {
                                                                                                                                                                                                                                                                                                                          server.sendHeader(
                                                                                                                                                                                                                                                                                                                                "Location",
                                                                                                                                                                                                                                                                                                                                    "/"
                                                                                                                                                                                                                                                                                                                          );

                                                                                                                                                                                                                                                                                                                            server.send(
                                                                                                                                                                                                                                                                                                                                    303,
                                                                                                                                                                                                                                                                                                                                        "text/plain",
                                                                                                                                                                                                                                                                                                                                            ""
                                                                                                                                                                                                                                                                                                                            );
                                                                                                                                                                                                                                                                                                                        }


                                                                                                                                                                                                                                                                                                                        void startWebServer() {
                                                                                                                                                                                                                                                                                                                              server.on(
                                                                                                                                                                                                                                                                                                                                    "/",
                                                                                                                                                                                                                                                                                                                                        []() {
                                                                                                                                                                                                                                                                                                                                                  server.send(
                                                                                                                                                                                                                                                                                                                                                            200,
                                                                                                                                                                                                                                                                                                                                                                    "text/html",
                                                                                                                                                                                                                                                                                                                                                                            makeWebPage()
                                                                                                                                                                                                                                                                                                                                                  );
                                                                                                                                                                                                                                                                                                                                                }
                                                                                                                                                                                                                                                                                                                                            );


                                                                                                                                                                                                                                                                                                                                              server.on(
                                                                                                                                                                                                                                                                                                                                                    "/led/on",
                                                                                                                                                                                                                                                                                                                                                        []() {
                                                                                                                                                                                                                                                                                                                                                                  setLED(true);

                                                                                                                                                                                                                                                                                                                                                                        Serial.println("LED ON");

                                                                                                                                                                                                                                                                                                                                                                              drawDashboard();

                                                                                                                                                                                                                                                                                                                                                                                    goHome();
                                                                                                                                                                                                                                                                                                                                                        }
                                                                                                                                                                                                                                                                                                                                                    );


                                                                                                                                                                                                                                                                                                                                                      server.on(
                                                                                                                                                                                                                                                                                                                                                            "/led/off",
                                                                                                                                                                                                                                                                                                                                                                []() {
                                                                                                                                                                                                                                                                                                                                                                          setLED(false);

                                                                                                                                                                                                                                                                                                                                                                                Serial.println("LED OFF");

                                                                                                                                                                                                                                                                                                                                                                                      drawDashboard();

                                                                                                                                                                                                                                                                                                                                                                                            goHome();
                                                                                                                                                                                                                                                                                                                                                                }
                                                                                                                                                                                                                                                                                                                                                            );


                                                                                                                                                                                                                                                                                                                                                              server.on(
                                                                                                                                                                                                                                                                                                                                                                    "/beep",
                                                                                                                                                                                                                                                                                                                                                                        []() {
                                                                                                                                                                                                                                                                                                                                                                                  Serial.println("beep");

                                                                                                                                                                                                                                                                                                                                                                                        beep(
                                                                                                                                                                                                                                                                                                                                                                                                    900,
                                                                                                                                                                                                                                                                                                                                                                                                            180
                                                                                                                                                                                                                                                                                                                                                                                        );

                                                                                                                                                                                                                                                                                                                                                                                              drawDashboard();

                                                                                                                                                                                                                                                                                                                                                                                                    goHome();
                                                                                                                                                                                                                                                                                                                                                                                    }
                                                                                                                                                                                                                                                                                                                                                                                );


                                                                                                                                                                                                                                                                                                                                                                                  server.on(
                                                                                                                                                                                                                                                                                                                                                                                        "/sweep",
                                                                                                                                                                                                                                                                                                                                                                                            []() {
                                                                                                                                                                                                                                                                                                                                                                                                      buzzerSweep();

                                                                                                                                                                                                                                                                                                                                                                                                            drawDashboard();

                                                                                                                                                                                                                                                                                                                                                                                                                  goHome();
                                                                                                                                                                                                                                                                                                                                                                                            }
                                                                                                                                                                                                                                                                                                                                                                                        );


                                                                                                                                                                                                                                                                                                                                                                                          server.on(
                                                                                                                                                                                                                                                                                                                                                                                                "/test",
                                                                                                                                                                                                                                                                                                                                                                                                    []() {
                                                                                                                                                                                                                                                                                                                                                                                                              fullHardwareTest();

                                                                                                                                                                                                                                                                                                                                                                                                                    goHome();
                                                                                                                                                                                                                                                                                                                                                                                                    }
                                                                                                                                                                                                                                                                                                                                                                                                     . );


                                                                                                                                                                                                                                                                                                                                                                                                       server.begin();

                                                                                                                                                                                                                                                                                                                                                                                                         Serial.println(
                                                                                                                                                                                                                                                                                                                                                                                                                "web controller started"
                                                                                                                                                                                                                                                                                                                                                                                                         );
                                                                                                                                                                                                                                                                                                                                                                                                        }


                                                                                                                                                                                                                                                                                                                                                                                                        void startupTest() {
                                                                                                                                                                                                                                                                                                                                                                                                              Serial.println();
                                                                                                                                                                                                                                                                                                                                                                                                                Serial.println("startup test");

                                                                                                                                                                                                                                                                                                                                                                                                                  blinkLED(
                                                                                                                                                                                                                                                                                                                                                                                                                        2,
                                                                                                                                                                                                                                                                                                                                                                                                                            100
                                                                                                                                                                                                                                                                                                                                                                                                                  );

                                                                                                                                                                                                                                                                                                                                                                                                                    startupSound();


                                                                                                                                                                                                                                                                                                                                                                                                                      if (oledReady) {
                                                                                                                                                                                                                                                                                                                                                                                                                            showMessage(
                                                                                                                                                                                                                                                                                                                                                                                                                                      "MARKI",
                                                                                                                                                                                                                                                                                                                                                                                                                                            "OLED working"
                                                                                                                                                                                                                                                                                                                                                                                                                            );

                                                                                                                                                                                                                                                                                                                                                                                                                                delay(500);
                                                                                                                                                                                                                                                                                                                                                                                                                        }


                                                                                                                                                                                                                                                                                                                                                                                                                          showMessage(
                                                                                                                                                                                                                                                                                                                                                                                                                                "MARKI WIFI",
                                                                                                                                                                                                                                                                                                                                                                                                                                    WiFi.softAPIP().toString()
                                                                                                                                                                                                                                                                                                                                                                                                                          );

                                                                                                                                                                                                                                                                                                                                                                                                                            delay(700);


                                                                                                                                                                                                                                                                                                                                                                                                                              successSound();

                                                                                                                                                                                                                                                                                                                                                                                                                                drawDashboard();
                                                                                                                                                                                                                                                                                                                                                                                                                                }


                                                                                                                                                                                                                                                                                                                                                                                                                                void setup() {
                                                                                                                                                                                                                                                                                                                                                                                                                                      Serial.begin(
                                                                                                                                                                                                                                                                                                                                                                                                                                            115200
                                                                                                                                                                                                                                                                                                                                                                                                                                      );

                                                                                                                                                                                                                                                                                                                                                                                                                                        delay(500);


                                                                                                                                                                                                                                                                                                                                                                                                                                          randomSeed(
                                                                                                                                                                                                                                                                                                                                                                                                                                                micros()
                                                                                                                                                                                                                                                                                                                                                                                                                                                  );


                                                                                                                                                                                                                                                                                                                                                                                                                                                    pinMode(
                                                                                                                                                                                                                                                                                                                                                                                                                                                            LED_PIN,
                                                                                                                                                                                                                                                                                                                                                                                                                                                                OUTPUT
                                                                                                                                                                                                                                                                                                                                                                                                                                                    );

                                                                                                                                                                                                                                                                                                                                                                                                                                                      pinMode(
                                                                                                                                                                                                                                                                                                                                                                                                                                                            BUZZER_PIN,
                                                                                                                                                                                                                                                                                                                                                                                                                                                                OUTPUT
                                                                                                                                                                                                                                                                                                                                                                                                                                                                  );


                                                                                                                                                                                                                                                                                                                                                                                                                                                                    setLED(false);


                                                                                                                                                                                                                                                                                                                                                                                                                                                                      Serial.println();
                                                                                                                                                                                                                                                                                                                                                                                                                                                                        Serial.println("Marki starting");
                                                                                                                                                                                                                                                                                                                                                                                                                                                                          Serial.println();

                                                                                                                                                                                                                                                                                                                                                                                                                                                                            Serial.println("LED GPIO 18");
                                                                                                                                                                                                                                                                                                                                                                                                                                                                              Serial.println("Buzzer GPIO 19");
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                Serial.println("OLED SDA GPIO 21");
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  Serial.println("OLED SCL GPIO 22");

                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    Serial.println();


                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      oledReady = startOLED();


                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        if (oledReady) {
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                showBootScreen();
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        } else {
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                Serial.println(
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          "continuing without OLED"
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                );

                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    errorSound();
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            }


                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              if (!startWiFi()) {
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    Serial.println(
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              "WiFi startup failed"
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    );

                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        if (oledReady) {
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  showMessage(
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            "WIFI ERROR",
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    "router skill issue"
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  );
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                }

                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    errorSound();

                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        return;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            }


                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              startWebServer();


                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                startupTest();


                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  Serial.println();
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    Serial.println("Marki ready");
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      Serial.println("ESP32 locked in");


                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        Serial.print("Connect to: ");
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          Serial.println(
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                WIFI_NAME  );


                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  Serial.print("Open http://");
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    Serial.println(
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            WiFi.softAPIP()
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    );
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    }


                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    void loop() {
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          server.handleClient();


                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            if (
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                .   millis() - lastScreenUpdate >= 2500
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  ) {
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        lastScreenUpdate = millis();

                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            drawDashboard();
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              }


                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                // Tiny pulse so I can tell the main loop is still running.
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  if (
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      !ledOn &&
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          millis() - lastHeartbeat >= 5000
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  ) {
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        lastHeartbeat = millis();

                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            digitalWrite(
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      LED_PIN,
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            HIGH
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            );

                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                delay(20);

                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    digitalWrite(
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              LED_PIN,
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    LOW
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    );
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                }


                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  delay(5);
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            }
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  }
                                                                                                            }
      }
}
)