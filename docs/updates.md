# marki updates

this is the little running log for marki. not every update is a clean victory. some of them are just me moving one wire, getting an error, saving the session, and trying again because that is apparently how hardware works.

## november 22, 2026: the newer debugging clips

### wiring the buzzer and LED

[watch the D5 and D6 wiring attempt](https://lapse.hackclub.com/timelapse/hvsxg6gp-3WR)

i wired the buzzer and LED to D5 and D6 as an early attempt. an error message interrupted the session before it was fully finished, so this is kept as a checkpoint instead of being presented as a final circuit.

### writing the first LED test

[watch the first LED test code session](https://lapse.hackclub.com/timelapse/IgunjRW6FQJi)

i wrote the first Arduino IDE test for the LED blinking setup so i could check whether the code and the physical parts were talking to each other at all.

### debugging the firmware and hardware

[watch the firmware and hardware debugging session](https://lapse.hackclub.com/timelapse/crfJcFE4N9NL)

this was the part where i kept switching between code edits and hardware fixes because the weirdest problems are usually hiding in the least suspicious wire.

## what made it into the repo

- the ten build photos and ten Arduino screenshots are in [`../assets/`](../assets/)
- the architecture and breadboard diagrams are in [`../assets/diagrams/`](../assets/diagrams/)
- the full PDF and Word reports are in [`build-report/`](build-report/)
- the sanitized ESP32 LED and buzzer test is in [`../firmware/`](../firmware/)
- the older ESP8266 OLED dashboard draft is in [`../firmware/`](../firmware/)
- the older Lapse links are still in the main [README](../README.md)

## current reality check

the repo now has the source for the small LED and buzzer test, but the OLED wiring and two-board communication are still being checked. the D5 and D6 clip is useful history. it is not proof that the final GPIO map is D5 and D6.

the next useful step is to label the exact board model, trace the wires with power disconnected, and update [`pin-map.csv`](pin-map.csv) only after the physical connections and firmware agree.
