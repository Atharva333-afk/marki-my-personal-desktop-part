# Marki, my personal desktop partner

ok so this is Marki.

Test from PushB

Marki is basically this little desktop partner i have been trying to build out of ESP boards, tiny screens, wires, code, drawings, and honestly way more experiments than i expected when i first started lol.

the original idea was pretty simple. i wanted something small that could sit near my computer and show me useful stuff without making me open another app every five seconds. maybe it could show the time, my current task, a focus timer, a message, or just a little face when nothing else was happening.

then the idea kept growing.

i started thinking about how i could control it from my phone. then i wanted a proper startup animation. then i wanted a bigger dashboard that could run on a TV. then i started thinking about using servos to let Marki physically press the buttons on my clock.

so now Marki is not really just one breadboard anymore. it is becoming a small system with a physical desk device, a big screen dashboard called Aty, a Mac companion idea, a bunch of handmade visual work, and some physical attachments that could let it interact with real things.

![Marki sitting on the workbench](assets/images/marki%2Dworkbench%2Dwiring.jpg)

i want this README to show the real version of the project. some things are working. some things exist in code but still need a proper hardware test. some things are only designed right now. i am keeping all of that clear because the messy process is honestly most of the story.

## what i actually want Marki to be

i already have a computer and a phone. i do not need Marki to badly copy either one of them.

i want it to do a few personal things really well.

### something useful beside my computer

the small Marki device should sit near me and show information that i want to keep visible. the main ideas are:

* the time and date
* the task i am currently supposed to be doing
* a focus timer
* active, away, and busy states
* custom messages sent from my phone
* a little animated face when nothing else needs the screen
* simple sounds and lights that actually mean something

i do not want a giant menu on a tiny OLED. the screen is only 128 by 64 pixels, so every page needs to be simple enough that i can understand it immediately.

### a little personality

the face is not the most necessary feature in the world, but it is one of my favorite parts of the idea.

![The early Marki face idea](creative/ui%2Dux/marki/marki%2Dface%2Dmockup.png)

without the face, it can very easily turn into another display showing numbers. with a face, a greeting, a blink, and a tiny status indicator, it starts feeling more like the desktop partner i imagined.

### something i can carry around

i also do not want Marki to only make sense on one exact desk.

the Fire TV part is important because a Fire TV Stick is actually small enough to carry around. if a place has a TV or another screen, i could plug it in, open Aty, connect it to my Mac, and make that place feel a little more like my own setup.

that is probably the best way i can explain the bigger goal. i want Marki to help me make almost any place my desk place.

## how all the parts connect in my head

the little physical Marki is the close up part. it has the OLED, LED, buzzer, ESP board, and whatever sensors or buttons i add later.

Aty is the big screen part. it is the dashboard with the clock, calendar, notes, music, information cards, and large shortcut buttons.

the Mac companion is the part that can do approved things on macOS when Aty asks. that could mean opening ChatGPT, VS Code, Messages, Terminal, or another app that i specifically allowed.

the clock attachment is an example of Marki doing something physical. instead of only changing pixels, it could eventually use a servo mechanism to press the real controls on my clock.

the rough idea looks like this:

```text
my phone
   │
   │ local controls
   ▼
small Marki device
ESP32, OLED, LED, buzzer
   │
   │ future connection
   ▼
Mac companion  ◀────▶  Aty on a TV or another screen
   │                     dashboard, music, shortcuts
   │
   ▼
physical stuff like the clock attachment
```

<<<<<<< Updated upstream
that is the direction. it is not a diagram of everything already working right now.
=======
these are the older build videos so you can see the project happening over time:
>>>>>>> Stashed changes

## where the project honestly stands right now

<<<<<<< Updated upstream
this is the part i care about being truthful with.
=======
## newer build logs

the newer clips are where the project got a little less theoretical and a lot more annoying in the normal hardware-project way. there was wiring, a first LED test, an error message, and then the classic loop of changing code and checking wires again.

- [wiring the buzzer and LED to D5 and D6, part 1](https://lapse.hackclub.com/timelapse/hvsxg6gp-3WR) shows the first wiring attempt. the error message interrupted the session, so i saved the progress and kept the setup as a build-log checkpoint.
- [first LED test code writing session](https://lapse.hackclub.com/timelapse/IgunjRW6FQJi) shows the first Arduino IDE test for blinking the LED and checking that the setup was doing what i thought it was doing.
- [too much debugging and problems connecting firmware and hardware](https://lapse.hackclub.com/timelapse/crfJcFE4N9NL) shows the less glamorous part where i kept switching between code edits and hardware fixes because apparently the wires wanted to have opinions too.

the D5 and D6 wiring in the first clip is an earlier attempt. the small ESP32 test that is actually committed in this repo uses GPIO 18 for the LED and GPIO 19 for the buzzer. i am keeping that distinction visible instead of pretending every test was the same circuit.

## how it all comes together
>>>>>>> Stashed changes

### things i have actually seen work

* the ESP32 accepted the controller firmware and ran it
* the ESP32 created a local WiFi network called `Marki`
* my phone connected to that network
* the local controller page opened on my phone
* the buzzer made a sound when i pressed its control
* the OLED was retested and visibly displayed text
* the firmware Android scaffold built and its tiny default unit test ran offline
* the clock designs passed the digital checks recorded inside their own folders

### things that exist but still need a better real test

* the LED has a known 220 ohm resistor now, but i still need to confirm the final on and off test
* the OLED diagnostic sketch exists and searches the common display addresses, but it still needs another clean upload and recorded run
* the full boot animation exists in firmware as 198 bitmap frames, but i still need to confirm the complete sequence on the real display
* the Marki homepage exists in code with the face, blinking eyes, greeting, and status pulse, but it still needs an end-to-end hardware check
* the Aty visual archive shows much more developed dashboards, including local music versions, but the Fire TV source in this repo has not caught up to those screens
* the clock CAD has a lot of digital verification, but none of that replaces printing and testing the mechanism on the actual clock

<<<<<<< Updated upstream
### things that are still planned
=======
- the project has a clear hardware direction
- the boards and displays have been physically tested
- early wiring setups have been documented
- a small ESP32 LED and buzzer controller has been uploaded and documented
- the tested sketch and safe upload notes are in the repo, not trapped in one Arduino IDE tab
- the older ESP8266 OLED dashboard draft is preserved with its password removed
- the two board communication idea is being worked toward
- build progress is saved in Lapse videos and photos
>>>>>>> Stashed changes

* communication between the two ESP boards
* a final pin map for the full build
* the finished Marki screen system with clock, tasks, focus, messages, and status pages
* a proper enclosure
* the complete Fire TV dashboard in this repository
* secure pairing between Aty and the Mac
* a Mac companion with a small list of allowed actions
* optional live weather, stock, calendar, and task data
* a physical clock actuator bench build

<<<<<<< Updated upstream
as of December 1, 2026, Marki is still very much a prototype. some pieces work for real, but the whole thing is definitely not finished yet.
=======
- confirm the exact pin map for every board and display
- finish reliable two way communication
- decide the final local hub interface
- clean up the wiring
- make a better case or mounting system
- test it for longer so random bugs show themselves
- add the OLED and two-board firmware after the pin map is checked
- test the ESP8266 OLED dashboard draft against the actual board and display
>>>>>>> Stashed changes

## how the hardware build started

the first main setup was an ESP8266 NodeMCU, a little OLED, a breadboard, and a bunch of jumper wires.

![The early ESP8266 and OLED setup](assets/images/marki%2Dboard%2Dand%2Doled.jpg)

i was learning very basic things at the same time i was trying to build the bigger idea.

* which pins were actually GPIO pins
* how the rows inside a breadboard connect
* what the center gap does
* how the power rails work
* what SDA and SCL mean
* how I2C lets the OLED work without using a ridiculous number of pins
* why i should check voltage instead of guessing from a picture

the original ESP8266 OLED idea used D1 and D2. the later ESP32 OLED test uses GPIO21 for SDA and GPIO22 for SCL.

### getting Arduino IDE to even understand the board

<<<<<<< Updated upstream
Arduino IDE did not have the ESP8266 board package when i started. i had to add the board package URL, install it through Boards Manager, and finally select `NodeMCU 1.0 (ESP12E Module)`.

the code compiled, so for a second i thought i was basically done.

i was not done.

the upload kept failing with this:

```text
Failed to connect to ESP8266:
Invalid head of packet (0x00)
```

i tried the port, upload speed, cable, reset button, flash button, unplugging it, and doing the same thing again while hoping it would suddenly care.

the board had power. the code compiled. the actual upload still did not work.

that was when i properly understood that compiling and uploading are two completely different wins.

### switching to the ESP32

i had an ESP32 DevKit V1, so i moved the small controller experiment over to that instead of losing the rest of my life to the ESP8266 upload problem.

the ESP32 version uses `WiFi.h` and `WebServer.h`. the LED test moved to GPIO18 and the buzzer test moved to GPIO19.

i installed the ESP32 board support, selected `DOIT ESP32 DEVKIT V1`, and uploaded it.

this time it actually worked.

![The successful ESP32 upload](<assets/arduino%2Dscreenshots/Screenshot 2026%2D11%2D22 at 10.05.44 PM.png>)

the output reached 100 percent, verified the data, and reset the board. that was a massive moment because i could finally test the project instead of only testing whether the computer could talk to the board.

## the first local controller

i wanted the first useful test to be very small.

the ESP32 creates its own WiFi network named `Marki`. it runs a local web server on port 80 and gives me three controls.

```text
/       opens the controller
/on     turns the LED output on
/off    turns the LED output off
/beep   plays a short buzzer tone
```

the page is extremely basic. it is basically a heading and three buttons. that is fine for this stage because i needed to know if the signal could travel from my phone to the ESP32 and then reach a real component.

### the buzzer was the first proper win

i connected my phone to the Marki network, opened the page, and pressed the buzzer control.

it beeped.

that one little sound confirmed the WiFi network, the local page, the request route, the firmware, the GPIO output, and the physical buzzer. it was a tiny feature, but it proved a lot.

### somehow the LED became the annoying part

the LED was supposed to be easier because it is literally one light.

the first test did not work. the phone page worked and the buzzer worked, but the LED did nothing.

i traced the breadboard one hole at a time. the basic path made sense, but then i realized i was not even sure what resistor i had used. i tried reading the tiny colored bands and genuinely could not tell whether one of them was burgundy, violet, or something else.

eventually i went through the ELEGOO kit and found an actual known 220 ohm resistor.

![The LED wiring while i was trying to figure it out](<assets/build%2Dphotos/IMG_6807(1).jpg>)

the circuit i want is simple:

```text
GPIO18
   │
220 ohm resistor
   │
positive side of the LED
   │
negative side of the LED
   │
ground
```

the new resistor is fitted, but i am not calling the LED finished until i actually see it react to both controls.

## the OLED and the Marki screen

the OLED matters because it is basically Marki's face and voice.

the dedicated screen test is in [`firmware/oled_screen_testing/`](firmware/oled_screen_testing/). it starts I2C on GPIO21 and GPIO22, checks address `0x3C`, checks `0x3D` if needed, initializes the SSD1306 display, and shows a little test page with the detected address and a counter.

the recorded OLED retest passed and text was visible on the screen. that does not mean the entire Marki interface is finished. it means the most important display part is alive and i have something real to build on.

### the homepage

the homepage code draws a little face on the left and the words `Hey... I am MARKI` on the right. it also has tiny status graphics, a battery-style shape, blinking eyes, and a small status pulse.

that code lives with the animation experiment in [`firmware/Animation test 1/`](<firmware/Animation test 1/>).

the homepage is much closer to what i want the device to feel like. it is not just a diagnostic saying the display is found. it actually starts giving Marki a personality.

## the animation i somehow made frame-by-frame

i made a full visual animation by hand, and yes the source PDF is actually 150 pages.

<p align="center">
  <img src="creative/animation/frames/frame001.png" width="49%" alt="The opening handmade animation frame">
  <img src="creative/animation/frames/frame060.png" width="49%" alt="The handmade animation beginning to grow">
</p>

<p align="center">
  <img src="creative/animation/frames/frame100.png" width="49%" alt="The handmade animation with more of the track drawn in">
  <img src="creative/animation/frames/frame150.png" width="49%" alt="The finished handmade animation frame">
</p>

<p align="center"><sub>this is the part i like seeing together because it actually shows how one small drawing slowly turned into the finished frame</sub></p>

[open the complete 150-page animation](creative/animation/marki%2Dfull%2Danimation%2D150%2Dpages.pdf)

the visual animation and the firmware version are not exactly the same kind of file. the PDF is the handmade visual sequence. the firmware experiment contains 198 monochrome frames converted into 128 by 64 bitmap arrays.

the device code plays those frames once during startup. each frame waits 67 milliseconds, which comes out to roughly 15 frames per second. when the last frame finishes, Marki moves to the homepage instead of looping the startup forever.

```text
handmade visual frames
          ↓
150-page PDF
          ↓
monochrome bitmap conversion
          ↓
198 frames inside the firmware
          ↓
the Marki homepage
```

the bitmap source still includes the original OLED Animation Maker attribution. the part i care about next is getting a clean hardware recording of the whole boot sequence and confirming it does not run out of space or freeze before the homepage.

## the bigger breadboard idea

![The bigger Marki setup with multiple boards](assets/build%2Dphotos/IMG_6784.jpg)

this picture is where the project starts looking like more than one board and one screen.

there are multiple controllers and displays sitting together, but i want to be clear about something. putting two boards on the same breadboard does not mean they are communicating.

i still need to choose how they should talk, which pins they should use, how they share ground, and how the whole thing is powered safely.

the general pin worksheet still keeps those parts as `TBD` on purpose. i would rather have a blank field than a confident wrong answer.

### the four-digit display idea

i also tried planning around a 5641AS four-digit display. i liked the idea of having a separate number display for time or a countdown while the OLED showed text.

the display has 12 pins. i started looking at two SN74HC595N shift registers so i could control it without using nearly every GPIO pin.

technically it could work, but the wiring was getting ridiculous. there were segment lines, digit selection, resistors, and possibly transistor driving to think about before the main Marki screen was even stable.

so i paused that idea. if i bring it back, a TM1637-style module with a built-in driver will probably make way more sense.

## what is inside the firmware folder

the firmware folder is not one perfectly clean final program yet. it is a record of the experiments that got me here.

### the main ESP32 controller test

[`esp32_led_buzzer_test.ino`](firmware/esp32_led_buzzer_test/esp32_led_buzzer_test.ino) is the small controller that actually ran on the ESP32.

it uses:

* `Arduino.h`
* `WiFi.h`
* `WebServer.h`
* GPIO18 for the LED
* GPIO19 for the buzzer
* port 80 for the local page
* 115200 baud for Serial output

the WiFi password in that file is `CHANGE_ME_BEFORE_UPLOAD`. that is a placeholder, not a real password. it needs to be replaced locally before uploading.

### the OLED test

[`oled_screen_testing.ino`](firmware/oled_screen_testing/oled_screen_testing.ino) is the smaller display diagnostic. it uses `Wire`, `Adafruit_GFX`, and `Adafruit_SSD1306`.

this is the file i should use when i only want to know whether the display, address, pins, and refresh are working.

### the animation and homepage test

[`animation+homescreen`](<firmware/Animation test 1/animation+homescreen>) is huge because all the bitmap bytes are written directly into the source.

it contains the 198 frame boot animation, the homepage drawing, the blink timing, and the status pulse.

### the older experiments

there are also older WiFi, Arduino test board, and combined OLED, buzzer, and LED files. some of them have unfinished names, old ideas, or syntax problems.

i am keeping them because they show the path of the build, but nobody should assume every file under `firmware/` is ready to compile just because it ends in Arduino or C++ code.

some of the WiFi experiments use ignored `secrets.h` files and fake `secrets.example.h` templates. other files, including the small main controller, use a placeholder directly in the sketch. it is worth opening the exact file before following setup instructions.

### the Android folder inside firmware

there is an Android Compose project inside the firmware area too.

the offline debug build and default unit test passed when i checked them. that sounds more exciting than it is. the actual screen still says `Hello Android!`, and the test is the normal generated `2 + 2 == 4` check.

so the Android toolchain worked for that scaffold. the real Marki phone controller still needs to be designed and built.

## the creative side of Marki

i moved the drawing, animation, and UI work into [`creative/`](creative/) because it was starting to feel silly calling all of that random assets.

this stuff is part of the actual device. the face, startup, layout, logo, and dashboard change how Marki feels just as much as the hardware does.

### drawings

[`creative/drawings/`](creative/drawings/) is where the drawing side belongs.

the complete Marki animation is linked there, and the separate Berlin drawing sessions are clearly labeled as another creative project. i do not have all the original drawing scans inside the repo yet, so the folder says that honestly instead of pretending screenshots are source files.

### Marki UI and Aty UI

[the UI and UX folder](creative/ui%2Dux/) contains the little Marki face and the complete Aty visual history.

the Marki screen has to work within 128 by 64 pixels. the Aty screen has the opposite problem. it has a lot of space, but it still needs to be readable from across a room and usable with a Fire TV remote.

## Aty, the big screen part

Aty is basically the Amazon Fire TV Stick part of Marki.

if the small hardware is sitting next to me, Aty is the larger control panel behind it.

<p align="center">
  <img src="creative/ui%2Dux/aty%2Dmacro%2Dpad/verification/reference%2Dcomparison.png" width="100%" alt="The original Aty design beside the version i built from it">
</p>

<p align="center"><sub>the original idea is on the left and the version i built from it is on the right</sub></p>

<p align="center">
  <img src="creative/ui%2Dux/aty%2Dmacro%2Dpad/verification/dashboard%2Dmacos%2Dlocal%2Dmp3.png" width="49%" alt="Aty running on macOS with local music">
  <img src="creative/ui%2Dux/aty%2Dmacro%2Dpad/verification/dashboard%2Dandroid%2Dlocal%2Dmp3.png" width="49%" alt="Aty running on Android with local music">
</p>

<p align="center"><sub>the same dashboard idea running on macOS and Android</sub></p>

the [full Aty idea](docs/aty%2Dmacro%2Dpad%2Dfire%2Dtv.md) has its own note, but this is the main version of it.

### what i want to see on Aty

* shortcuts for ChatGPT, Antigravity, TextMate, VS Code, GitHub, Terminal, Gmail, Messages, and Photos
* a clock and calendar that i can read from far away
* notes and upcoming events
* weather and stock information
* a music player
* the connection state for my Mac
* settings for the display and shortcut behavior

everything should feel like one dashboard. i do not want it to look like a bunch of unrelated widgets taped to the same screen.

### using the TV to open things on my Mac

the TV is not supposed to become my whole Mac. it should only send a tiny request that the Mac companion understands.

```text
i select ChatGPT on the TV
          ↓
Aty sends a request over local WiFi
          ↓
the Mac companion checks the request
          ↓
ChatGPT opens on the Mac
```

pairing should be simple. the Mac can show its local address and a temporary code. i enter both on the TV once, and Aty remembers that Mac.

the companion should only understand actions i chose myself, like `open_chatgpt`, `open_vscode`, or `open_messages`.

if the TV asks for something unknown, the Mac should just reject it. there should never be a feature where the TV can send any Terminal command it wants or open any random file path.

### the music part

i want Aty to play packaged MP3 files without needing Spotify or the internet.

the player design includes play, pause, previous, next, shuffle, a seek position, artwork, title, artist, and automatic movement to the next song.

Spotify can still be the larger optional catalog. the important thing is being honest about which songs are actually stored locally. if a song only exists on Spotify, Aty can offer to open it there instead of acting like it can play offline.

### what Aty should remember

Aty should not reset itself every time the Fire TV restarts.

it should remember things like the selected date, calendar position, notes, selected song, music position, shuffle setting, display choices, custom shortcuts, and the paired Mac.

weather, stocks, Google Calendar, and Google Tasks can come later. those should be optional connections, and their private keys or account tokens should stay in private device storage.

### what is actually inside this repo right now

the visual archive has the original reference, logo, macOS versions, Android version, local music versions, Fire TV banner, music controls, and timer experiments.

the actual Fire TV source is in [`firedash/Software Amazon FireTV Side/`](<firedash/Software Amazon FireTV Side/>).

that project is still basically a Compose starter. the main screen says `Hello Android!`, and the current Gradle layout has problems that stopped me from getting a test run i could trust.

so the design is way ahead of the Fire TV source in this repository. the next useful step is fixing the build, putting one real Aty screen into it, and making sure a TV remote can move through every control.

## the clock attachment

the clock attachment started because i wanted Marki to be able to do something physical, not just display information.

the clock has four buttons on the back and a snooze bar on top. the idea is to add a removable printed mechanism that can press those real controls without permanently destroying or modifying the clock.

all of that work lives inside [the clock servo folder](<clock/Clock 3d Print Part/>).

![The main clock actuator CAD preview](<clock/Clock 3d Print Part/assembly-preview.png>)

### the five-servo version

the main revision has one servo for each control. four servos handle the rear buttons and one handles snooze.

each servo moves a guided plunger. springs return the plungers, printed stops limit the motion, and adjustment screws help set the final contact depth.

the rear part can be removed so the clock battery is still reachable. the original buttons also stay reachable by hand.

the digital checks found 14 connected manifold STL files and checked the modeled parts through the sampled assembly, removal, manual press, and servo positions. the model predicts about 1.329 millimeters of servo travel at 64 degrees and about 1.747 millimeters at 69 degrees.

those numbers come from the model. they do not tell me how stiff the real button is, how rough the print will be, or whether the servo has enough force without buzzing.

### the one-servo version

the [one-servo selector](<clock/Clock 3d Print Part/one-servo/>) tries to do all five controls with one servo and a mechanical selector drum.

the drum has six positions. one is Home, four line up with the rear buttons, and one handles snooze through a cable.

the servo can advance the selector or press the selected control depending on which direction it moves. a dial shows the current position.

the verification covers 23 printable parts, all six positions, repeated presses, 36 start and target state sequences, and 60 sampled assembly poses.

it uses fewer servos, but it is mechanically way more complicated. there is a ratchet, pawl, detent, sliding yoke, springs, and a Bowden cable. it is cool, but it definitely needs a real bench build before i trust it.

### the two-servo version

the [two-servo version](<clock/Clock 3d Print Part/two-servo/>) uses one servo to slide a carriage left and right. the second servo travels on that carriage and presses whichever control is selected.

the digital checks include nine closed STL files, 81 released sweep positions, 120 press and release positions, the five control stations, a park position, and assembly path checks.

the model predicts about 1.03 millimeters of travel past the resting rear button face and about 1.16 millimeters of movement at snooze.

again, that is all model behavior. the real print still has friction, backlash, wire drag, screw tolerances, and a real clock that may not match every assumed dimension.

### what i need to do before calling any clock version real

1. print the smallest fit pieces
2. compare them with the real clock and servos
3. test one moving channel by hand
4. make sure the button releases completely
5. set very small servo movements first
6. check that nearby buttons are not getting touched
7. repeat every press enough times to find the annoying failures

the CAD work is useful, but i am not going to call it a finished clock robot until it physically presses the clock and lets go properly.

## the resources and tools i used

i want to be pretty open about this part because i moved through a lot of different software while making Marki, and i was learning a bunch of it for the first time.

i did not start this project already knowing Git, Android development, Arduino, Markdown, or 3D printing. some tools were used to build things, some were used to record or research, and some were there to help me get past a roadblock without pretending i already knew everything.

### recording, research, and communication

i used Lookout to record work sessions. the recordings that are part of the project log are collected in [the Lapse record](docs/lapse%2Drecords.md).

for general research, documentation, inspiration, and looking at examples, i used Google Chrome and Polar Browser. i used Slack to talk with people, ask questions, and understand the Hack Club and Hackatime workflow better.

i also used Hackatime Desktop, the Hackatime editor extension, and WakaTime to track real work. the tracking setup changed while i was changing editors, so i do not want to act like every old login or heartbeat is automatically perfect. the recordings, files, Git history, and physical tests are there alongside the time logs for that reason.

### the editors and development apps

i started by writing code in VS Code because that was the editor i knew how to get around in. Arduino IDE was used for the ESP firmware and board uploads. Android Studio and the Android tools were used for the Android and Fire TV side.

my VS Code setup had a lot in it over time:

* Auto Rename Tag
* ES7+ React, Redux, and React Native snippets
* React Native snippet and customizer tools
* LOLO Editor Link
* Prettier
* Pylance
* C/C++ and C++ Dev Tools
* CMake Tools
* ESLint
* Hackatime
* WakaTime
* Live Server
* Rainbow CSV
* VS Code PDF
* Tailwind CSS IntelliSense
* SQL tools
* Dev Containers
* Markdown tools
* Debugger for Firefox
* Microsoft Edge Tools

not every extension did the same thing, and i am not saying all extensions are AI or that every one of them is bad. the problem was that midway through the project i started getting confused about editor logins, time tracking, and what some tools were doing in the background.

i asked about it in Slack, and my takeaway was that i should keep my workflow simpler and easier to explain. that is why i moved my main coding work to TextMate. i use it as a much more plain, text-based editor without the giant extension setup i had in VS Code. it still understands the language and syntax, but it leaves more of the actual work directly in front of me.

### design and other supporting software

i used Canva for design work and some of the animation and dashboard visuals. i also used Sketch for interface and visual work.

Amphetamine helped keep the Mac awake during longer tasks. SF Symbols is something i may use for the Apple side of the interface. Ollama is also something i might experiment with later, but it is not a finished Marki integration right now.

### learning Git while building this

before this project, i had basically never used Git properly. i did not really understand staging, commits, pushing, branches, or why a repository could suddenly contain files i did not mean to add.

early on, ChatGPT and Codex helped me push changes and get commits onto GitHub. that is also part of why the repository became messy in a few places. sometimes generated notes, support files, or other things ended up in the repo when i did not yet know what i should review first.

i understand Git a lot better now. i am still learning, but now i try to look through the diff, check what is being added, and understand the commit instead of only asking a tool to push everything for me.

### exactly how i used AI

i used ChatGPT and Codex mostly as learning tools and roadblock helpers.

based on the advice i got, i try to keep that help separate from the editor time i am personally tracking. i can read an explanation or look at a suggested fix, but then i need to understand it and write or rework it in TextMate. i do not want a live Codex change counted as if it were code i personally typed during a Hackatime session.

that included:

* explaining something when i did not understand why it was failing
* helping find syntax errors and obvious mistakes
* suggesting debugging steps after i had already tried my own checks
* helping me learn Git and GitHub at the beginning
* turning my spoken notes into readable Markdown
* checking a change for accidentally exposed passwords, keys, private variables, local addresses, or other confidential information before a commit
* helping organize documentation when i already knew what i wanted to say
* helping with the CAD and verification work for the small 3D printed clock attachment

i also used Clicky and Whisperflow to talk through ideas, dictate notes, and make explanations easier for me to follow. i am not very comfortable writing Markdown directly, so sometimes i speak the whole idea in my own words and use a tool to put the headings, links, lists, and images in the correct Markdown format.

speech-to-text and formatting tools may use AI internally, so i am still mentioning them here. the idea and the words start with me. the tool mostly helps turn everything i said into a file people can actually read.

Codex has sometimes created session notes or other logs beside the files it worked on. i noticed that, thought it looked weird, and asked about it in Slack. i am trying to keep those support files clearly separated and not pretend they are code i personally typed during a tracked coding session.

### the 3D printing part

the clock attachment is the part where i needed the most direct help because i genuinely do not know 3D printing yet.

Codex helped create and check the CAD models and verification files. that is a small part of the whole Marki project, not the main hardware, firmware, animation, dashboard, or interface work. my friend knows more about 3D printing and is supposed to help with the real printing side too.

i am saying that here because i do not want to act like i suddenly became a 3D modeling expert. the digital models are useful experiments, but they still need a person who understands printing and a real physical test.

### what came from me

the Marki idea, the goals, the hardware experiments, the wiring, the recordings, the visual direction, the tests i physically performed, and the way i want the whole thing to feel came from me.

AI helped me learn, debug, check, format, and get around places where i was stuck. it also contributed more directly to the Git work at the beginning and the CAD files. i still have to review those changes, test them, disclose the help, and take responsibility for what stays in the repository.

i do not want AI-generated work to be counted as if it were time i personally spent typing code. if i do not understand something or have not tested it, i should not call it finished just because a tool produced a file.

## the privacy stuff i do not want to forget

this project has had WiFi passwords, local network information, device controls, and plans for opening apps on my Mac. that is enough private stuff that i need to keep paying attention.

the current private `secrets.h` files are ignored by Git. the example headers use fake values. Android local configuration, signing files, common secret files, and local databases are ignored too.

the small main controller uses `CHANGE_ME_BEFORE_UPLOAD` as a placeholder instead of a real password.

i also went through the repo looking for private information before pushing it. i redacted the screenshots that needed it, and i removed the GPS information from the current copy of one photo.

there is still one really important warning. removing a password from the current file does not remove it from old Git history. an older device password was found in history, so that password needs to be changed. deleting text is not the same thing as rotating a credential.

### hardware safety too

* unplug power before moving wires
* check the voltage written on the real module
* make sure the boards share ground only after the power plan makes sense
* use current limiting with the LED
* check whether the buzzer can safely be driven by the GPIO
* do not send 5 volts into a part that only accepts 3.3 volts
* do not trust a photo more than the labels on the real board

for the future Mac companion, pairing needs to expire, trusted devices need to be removable, and every action needs to come from a tiny approved list.

## the tests and proof i have

i have photos, Arduino screenshots, Lapse recordings, source files, and CAD verification. none of those proves everything on its own, but together they show how the project changed.

the [hardware gallery](assets/README.md) has the breadboard photos and Arduino evidence.

the [creative folder](creative/) has the face, full animation, Aty reference, and interface versions.

the [clock photos](<clock/Clock 3d Print Part/reference-photos/>) show the actual clock from different angles.

the [full Lapse record](docs/lapse%2Drecords.md) has 26 unique links. it includes Marki, Aty, the clock, Descreened, and the separate Berlin drawing work. the other projects are labeled separately so they do not get used as fake Marki progress.

the Marki recordings cover the early wiring, cable management, buzzer and LED work, firmware debugging, OLED tests, homepage, bitmap work, animation, Aty design, Marki UI work, and clock measurement.

the `final outlay` and `holo holding` recordings are only there as logging records. i am not using them as proof that a finished feature exists.

### what i was actually able to test this time

the firmware Android debug build and its default unit test passed offline.

Android lint could not run offline because one of its needed files was not cached.

the Fire TV build was blocked by its existing project layout.

all seven clock Python files passed a syntax check. i could not rerun the full geometry commands because `manifold3d` and OpenSCAD were missing.

the Arduino sketches could not be recompiled there because the Arduino command line tool was not installed. some of the older exploratory sketches also already had syntax problems.

so when i say something passed, i am trying to say exactly what passed instead of making one green check sound like the whole project is finished.

## running the small ESP32 controller

for the first controller test, i need an ESP32 compatible board, Arduino IDE with ESP32 support, a safe LED circuit, a suitable buzzer, and a USB data cable.

1. open [`esp32_led_buzzer_test.ino`](firmware/esp32_led_buzzer_test/esp32_led_buzzer_test.ino)
2. replace `CHANGE_ME_BEFORE_UPLOAD` locally
3. check that the test wiring really uses GPIO18 and GPIO19
4. select the correct ESP32 board and USB port
5. compile and upload
6. open Serial Monitor at 115200 baud
7. connect a phone to the `Marki` network
8. open the address printed by the board, normally `http://192.168.4.1`
9. try the buzzer and then carefully test the LED

the phone will probably complain that the WiFi has no internet. that is normal. the ESP32 is making its own local network.

## running the OLED test

the OLED test needs Adafruit GFX, Adafruit SSD1306, and a compatible 128 by 64 I2C display.

1. check the display voltage and pin labels
2. connect SDA and SCL only after confirming the intended board pins
3. use a shared ground and the right supply voltage
4. open [`oled_screen_testing.ino`](firmware/oled_screen_testing/oled_screen_testing.ino)
5. compile and upload
6. watch Serial Monitor for the detected address
7. check that the counter on the OLED keeps updating

i want this smaller test to pass before i load the giant animation source again.

## running the boot animation

the animation file is huge because each 128 by 64 frame takes 1024 bytes before the C++ formatting around it.

before uploading it, i need to check the compiled size, confirm the OLED with the small test, verify the I2C address, and make sure the animation file is opened as a real Arduino sketch.

then i need to power cycle the board and watch for three things:

* all 198 frames play
* the timing stays stable
* the homepage appears and keeps running afterward

that will be the real proof that the full startup flow works.

## running the Fire TV side

right now there is not a trustworthy one-command Fire TV build.

the Gradle project needs to be repaired first. after that, the sensible order is to build the starter, replace the placeholder with one real Aty screen, add focusable controls, and test the whole page with a TV remote in an Android TV emulator.

pairing and Mac control should come after the dashboard itself is stable.

## working with the clock CAD

the clock folder has OpenSCAD source, STL exports, Python verification files, previews, reference photos, and ZIP packs.

each clock version has its own README with the exact print and assembly notes. i should start with the fit samples, not the largest possible print.

the verification tools need the Python packages named in those folders and a working OpenSCAD installation. even after those checks pass, the first physical servo movement should be small and nowhere near the full possible angle.

## where everything lives

```text
Marki project
│
├── README.md
│
├── assets
│   ├── hardware photos
│   ├── build photos
│   └── Arduino screenshots
│
├── creative
│   ├── drawings
│   ├── animation
│   └── ui ux
│       ├── Marki face
│       └── Aty visual history
│
├── docs
│   ├── wiring notes
│   ├── pin map
│   ├── Aty idea
│   ├── next steps
│   └── Lapse records
│
├── firmware
│   ├── ESP32 controller
│   ├── OLED test
│   ├── animation and homepage
│   ├── older hardware experiments
│   └── Android scaffold
│
├── firedash
│   └── Fire TV starter
│
└── clock
    └── Clock 3d Print Part
        ├── main five-servo version
        ├── one-servo version
        ├── two-servo version
        ├── STL files
        ├── verification
        └── reference photos
```

these are the most useful deeper notes:

* [shorter build story](docs/README.md)
* [circuit wiring](docs/circuit%2Dwiring.md)
* [pin map](docs/pin%2Dmap.csv)
* [parts and next steps](docs/parts%2Dand%2Dnext%2Dsteps.md)
* [full Aty idea](docs/aty%2Dmacro%2Dpad%2Dfire%2Dtv.md)
* [all Lapse records](docs/lapse%2Drecords.md)
* [hardware pictures](assets/README.md)
* [creative work](creative/README.md)
* [firmware notes](firmware/README.md)
* [clock attachment](<clock/Clock 3d Print Part/README.md>)
* [clock verification](<clock/Clock 3d Print Part/VERIFICATION.md>)

## what i want to do next

i do not need to do every possible Marki idea at the same time. that is exactly how i end up with five unfinished screens and one mysterious wire.

### first, finish the small hardware checks

* retest the LED with the known resistor
* upload the OLED diagnostic again
* write down the exact board and display models
* finish the real pin map
* take one clean picture from above
* decide whether the second ESP board is actually useful

### then, finish the little Marki experience

* test the full boot animation
* confirm the homepage after the animation
* add the clock and date page
* add the current task page
* add a focus timer
* add custom messages and status modes
* keep all of it readable on the tiny screen

### clean up the firmware after that

* separate the giant generated frame data from the normal program logic
* make the local controller page nicer on a phone
* compile every active sketch with a written board target
* clearly archive experiments i am no longer using

### get Aty onto the real Fire TV path

* repair the Gradle setup
* build one real dashboard screen
* make every important control work with a D pad
* add local saved state
* add the packaged music player
* test in an Android TV emulator
* test on a physical Fire TV Stick

### only then connect it to the Mac

* write the exact list of allowed actions
* add temporary code pairing
* save trusted devices locally
* reject unknown requests
* show the real connection state
* let me forget a paired TV or Mac

### and eventually finish the physical side

* choose a cleaner power setup
* reduce the jumper wire chaos
* design a real enclosure
* keep the screen visible at a normal desk angle
* print the smallest clock fit tests
* build and calibrate one clock channel
* repeat the physical test enough times that i trust it

## what this project has taught me so far

the breadboard stopped looking like random holes once i learned to trace the hidden rows.

the ESP8266 taught me that code compiling does not mean the board accepted it.

the LED taught me that the tiny resistor stripes are somehow important enough to ruin an entire afternoon.

the buzzer taught me that one small thing working can prove more than ten big features sitting in a plan.

the OLED taught me that the screen is not just another component. it is basically the part that makes Marki feel alive.

Aty taught me that a nice screenshot and a finished TV app are definitely not the same thing.

the clock CAD taught me that a model can pass a lot of checks and still need a completely honest physical test.

looking through the Git history taught me that deleting a password from the current file does not magically erase every older copy.

and the whole repo has taught me that the weird failed parts are worth keeping. they explain why i changed direction, why certain features are paused, and why the current version looks the way it does.

## the actual goal

i want Marki to feel like one personal thing, not a folder full of unrelated Arduino tests and screenshots.

the small device should sit next to me. Aty should give me the bigger dashboard. the Mac companion should only do the few things i trust it to do. the animation and UI should make the whole system feel like mine. the physical extensions should be useful instead of moving just because they can.

i want to be able to carry part of my setup somewhere, plug it in, and feel ready to work.

right now Marki is still breadboards, code experiments, 198 bitmap frames, a 150-page animation, dashboard pictures, CAD mechanisms, and a lot of stuff that needs another test.

but it is real progress.

the local controller worked. the buzzer beeped. the OLED displayed text. the face exists. the animation exists. Aty has a real direction. the clock attachments have real models and real verification notes.

it is still becoming the thing i imagined, and honestly that is the whole point of keeping this repo.
=======
the uploaded ESP32 LED and buzzer test, plus safe upload notes, live in [firmware](firmware/README.md).

the running list of build updates is in [the updates log](docs/updates.md).
>>>>>>> Stashed changes
