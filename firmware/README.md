# Marki firmware

## ESP32 LED and buzzer test

[`esp32_led_buzzer_test.ino`](esp32_led_buzzer_test/esp32_led_buzzer_test.ino) is the small hardware test that was uploaded to the ESP32. It starts a local access point, serves a simple controller page, and lets me switch the LED or trigger a short buzzer sound.

The pin assignments used in this test are GPIO 18 for the LED and GPIO 19 for the buzzer. They are specific to this test build, not a confirmed map for the OLED or the eventual two-board setup.

Before uploading, replace `CHANGE_ME_BEFORE_UPLOAD` with a private password locally. Do not commit that password back to this repository.

## Local Wi-Fi configuration

The Wi-Fi sketches that previously contained local network or access-point values now read them from `secrets.h` in the same sketch folder. Each affected folder has a `secrets.example.h` with fake values. Copy that example to `secrets.h` and replace every placeholder before compiling on a new machine. The local `secrets.h` files are ignored by Git; never stage them.

The affected folders are `esp32_led_buzzer_test/`, `Arduino test board/`, and `OLED+Buzzers+LED, testing/OLED+Buzz+LED tet/OBL test/`. A missing `secrets.h` stops compilation without printing any credential. Existing sketches may still have unrelated syntax or board setup issues.

The former local Wi-Fi password and device access-point passwords should be changed on the router or device before using these sketches again. Removing values from source does not invalidate passwords that were already saved in Git history or local copies.

## Upload notes

1. Open the sketch in Arduino IDE with an ESP32-compatible board selected.
2. Confirm the actual LED and buzzer wiring before connecting power.
3. Set a local access-point password in the sketch.
4. Upload and open Serial Monitor at 115200 baud.
5. Connect to the `Marki` network and open the IP address printed by the board.

The Arduino screenshots in [`../assets/arduino-screenshots/`](../assets/arduino-screenshots/) document the original compile and upload session. They are evidence of this small test, not proof that the final hardware design is complete.
