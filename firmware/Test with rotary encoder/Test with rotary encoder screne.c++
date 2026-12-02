#include <SPI.h>
#include <Adafruit_GFX.h>
#include <Adafruit_ST7735.h>

// TFT display pins
const int TFT_SCK  = 15;
const int TFT_MOSI = 23;
const int TFT_CS   = 5;
const int TFT_DC   = 4;
const int TFT_RST  = 17;

// Rotary encoder pins
const int ENCODER_A      = 2;
const int ENCODER_B      = 16;
const int ENCODER_BUTTON = 3;

Adafruit_ST7735 screen(TFT_CS, TFT_DC, TFT_RST);

int knobPosition = 0;
int previousAState;

void setup() {
  Serial.begin(115200);

  pinMode(ENCODER_A, INPUT_PULLUP);
  pinMode(ENCODER_B, INPUT_PULLUP);
  pinMode(ENCODER_BUTTON, INPUT_PULLUP);

  previousAState = digitalRead(ENCODER_A);

  SPI.begin(TFT_SCK, -1, TFT_MOSI, TFT_CS);

  screen.initR(INITR_BLACKTAB);
  screen.setRotation(1);
  screen.fillScreen(ST77XX_BLACK);

  screen.setTextColor(ST77XX_WHITE);
  screen.setTextSize(2);
  screen.setCursor(8, 15);
  screen.println("Marki Test");

  screen.setTextSize(1);
  screen.setCursor(8, 50);
  screen.println("Turn the knob");

  screen.setCursor(8, 65);
  screen.println("Press the knob");

  showPosition();

  Serial.println("Marki display and encoder test started.");
}

void loop() {
  int currentAState = digitalRead(ENCODER_A);

  if (currentAState != previousAState) {
    if (digitalRead(ENCODER_B) != currentAState) {
      knobPosition++;
    } else {
      knobPosition--;
    }

    Serial.print("Knob position: ");
    Serial.println(knobPosition);

    showPosition();
    previousAState = currentAState;
  }

  if (digitalRead(ENCODER_BUTTON) == LOW) {
    Serial.println("Encoder button pressed.");

    screen.fillRect(0, 105, 160, 30, ST77XX_BLUE);
    screen.setTextColor(ST77XX_WHITE);
    screen.setTextSize(2);
    screen.setCursor(8, 112);
    screen.println("PRESSED");

    delay(250);
  }
}

void showPosition() {
  screen.fillRect(0, 85, 160, 20, ST77XX_BLACK);

  screen.setTextColor(ST77XX_GREEN);
  screen.setTextSize(2);
  screen.setCursor(8, 85);
  screen.print("Pos: ");
  screen.print(knobPosition);
}