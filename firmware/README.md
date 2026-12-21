# marki firmware

## ESP32 LED and buzzer test

[`esp32_led_buzzer_test.ino`](esp32_led_buzzer_test/esp32_led_buzzer_test.ino) is the small hardware test that was uploaded to the ESP32. it starts a local access point, serves a tiny controller page, and lets me switch the LED or trigger a short buzzer sound.

the pin assignments used in this test are GPIO 18 for the LED and GPIO 19 for the buzzer. they belong to this test build only. they are not a confirmed map for the OLED or the eventual two-board setup.

before uploading, replace `CHANGE_ME_BEFORE_UPLOAD` with a private password locally. do not commit that password back to this repository.

## Local Wi-Fi configuration

The Wi-Fi sketches that previously contained local network or access-point values now read them from `secrets.h` in the same sketch folder. Each affected folder has a `secrets.example.h` with fake values. Copy that example to `secrets.h` and replace every placeholder before compiling on a new machine. The local `secrets.h` files are ignored by Git; never stage them.

The affected folders are `esp32_led_buzzer_test/`, `Arduino test board/`, and `OLED+Buzzers+LED, testing/OLED+Buzz+LED tet/OBL test/`. A missing `secrets.h` stops compilation without printing any credential. Existing sketches may still have unrelated syntax or board setup issues.

The former local Wi-Fi password and device access-point passwords should be changed on the router or device before using these sketches again. Removing values from source does not invalidate passwords that were already saved in Git history or local copies.

## Upload notes

1. open the sketch in Arduino IDE with an ESP32-compatible board selected.
2. confirm the actual LED and buzzer wiring before connecting power.
3. set a local access-point password in the sketch.
4. upload and open Serial Monitor at 115200 baud.
5. connect to the `Marki` network and open the IP address printed by the board.

the Arduino screenshots in [`../assets/arduino-screenshots/`](../assets/arduino-screenshots/) document the original compile and upload session. they are evidence of this small test, not proof that the final hardware design is complete.

the newer Lapse clips show the messy lead-up to this test:

- [D5 and D6 wiring attempt](https://lapse.hackclub.com/timelapse/hvsxg6gp-3WR)
- [first LED test code session](https://lapse.hackclub.com/timelapse/IgunjRW6FQJi)
- [firmware and hardware debugging](https://lapse.hackclub.com/timelapse/crfJcFE4N9NL)

## ESP8266 OLED dashboard draft

[`DeskCompanion_ESP8266_Draft.ino`](esp8266_dashboard_draft/DeskCompanion_ESP8266_Draft.ino) is the older dashboard draft from the source archive. it includes an OLED clock, task view, focus timer, status screen, and a local phone control page.

this file is published as a draft because the board model, OLED wiring, and final power setup still need to be checked. its access-point password is replaced with `CHANGE_ME_BEFORE_UPLOAD`, just like the ESP32 test. the code is useful history and a starting point, not a claim that the full desk companion is finished.
