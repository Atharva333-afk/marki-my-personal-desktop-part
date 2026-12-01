# Aty Macro Pad, the Fire TV side of Marki

ok so this is Aty Macro Pad

Aty is basically the Amazon Fire TV Stick part of my bigger Marki idea.

Marki is supposed to be my personal desktop partner, but i don't want that to mean it can only work on one desk. the whole idea is to have something small and mildly hardware that i can carry around with me, bring to another room or another place, and make that place feel like my desk almost immediately.

i could plug the Fire TV Stick into a TV, open Aty, connect it to my Mac, and suddenly that screen becomes my personal dashboard and control panel.

so Aty is technically an app, but to me it is also a physical part of Marki because it lives on a small device that i can actually carry everywhere. it is the part that gives Marki a much bigger screen without me having to build another giant piece of hardware.

this is not meant to replace the little ESP boards, OLED screens, buttons, buzzers, or any of the other physical parts of Marki. those pieces can still be the little companion sitting close to me. Aty is more like the large screen side of the same system.

the little Marki hardware can be next to me, the Mac can do the actual computer work, and Aty can be open on the TV showing everything and giving me simple controls.

that is the bigger idea.

---

## why i want this

i like the idea of having a desk setup that feels like mine, but obviously i cannot carry my entire desk everywhere.

i can carry a Fire TV Stick, though.

if there is a TV or another compatible screen nearby, i could connect the stick and have the same basic control center i am used to. i would not need to rebuild my setup every time or keep ten different windows open on my laptop just to see basic information.

i want to be able to look up and see things like the time, weather, notes, music, and what i am supposed to be doing. then i want a few large buttons that can tell my Mac to open the apps i use.

basically, i want Aty to help any place become my desk place.

not literally the exact same desk, obviously, but the same feeling of having my stuff ready and knowing where everything is.

---

## what Aty would look like

when i open Aty, i imagine one clean landscape dashboard that fills the screen.

i don't want it to feel like a generic smart-home app with a million random switches. it should feel like a control center made specifically for me and the way i actually use my Mac.

the main screen could have:

- large shortcuts for ChatGPT, Antigravity, TextMate, Visual Studio Code, GitHub, Terminal, Gmail, Messages, and Photos
- a clock and calendar that are easy to read from across the room
- notes and upcoming events
- weather and stock information
- a small music player
- connection status for the paired Mac
- settings for the dashboard and the Fire TV remote

everything should fit together like one interface instead of feeling like a bunch of completely separate widgets taped onto the same screen.

the controls also need to be large because this is supposed to work with a Fire TV remote. it should still work with a mouse, keyboard, or touchscreen on other devices, but the TV version cannot depend on tiny buttons or complicated gestures.

if i am sitting across the room, i should be able to understand the screen and move between the important controls without fighting with it.

### what the dashboard currently looks like

this is the dashboard running on macOS with the local MP3 player:

![Aty dashboard on macOS with local MP3 playback](../creative/ui-ux/aty-macro-pad/verification/dashboard-macos-local-mp3.png)

and this is the same general dashboard running on Android, which is the side that can eventually become the Fire TV version:

![Aty dashboard on Android with local MP3 playback](../creative/ui-ux/aty-macro-pad/verification/dashboard-android-local-mp3.png)

there are more original references, comparison screenshots, and older interface ideas in the [Aty visual archive](../creative/ui-ux/aty-macro-pad/README.md).

---

## controlling my Mac from the TV

this is probably the most interesting part of Aty.

i want to select a button on the TV and have the matching app or website open on my Mac.

for example, i could select ChatGPT in Aty and ChatGPT would open on the Mac. i could select Visual Studio Code and it would open there too. the TV is not actually becoming the Mac and it is not trying to stream the whole computer. it is really just saying something like “hey, open this one thing” and the Mac handles the rest.

the basic flow would be:

```text
select a button in Aty on the Fire TV
                 ↓
Aty sends one small request over local Wi-Fi
                 ↓
the Aty companion on my Mac receives it
                 ↓
the requested app or website opens on the Mac
```

the Mac side would have a small companion running in the background. that companion would be the only thing allowed to open anything.

i want pairing to be simple. the Mac could show its local address and a temporary code. i enter those on the TV once, and then Aty remembers that Mac for later.

after pairing, the dashboard should clearly show whether the Mac is connected, disconnected, or still trying to connect. if the Mac is unavailable, Aty should still be useful as a local dashboard instead of turning into an error screen.

### keeping it safe

i do not want the Fire TV to be able to send arbitrary Terminal commands, open random files, or basically control everything on the Mac.

that would be way more access than this needs.

instead, the Mac companion should only understand a small list of actions that i chose myself. something like `open_chatgpt`, `open_vscode`, or `open_messages`. if Aty asks for something on that list, the Mac can do it. if it asks for something weird or unknown, the Mac just says no.

the temporary pairing code should expire, and a device should not become trusted unless i actually pair it. i also want to be able to forget a paired TV or Mac later.

the point is simple control, not remote access to my entire computer.

---

## the music part

i also want Aty to work as a small personal music player.

some MP3 files could be packaged directly with the app, which means those songs could play even without Spotify or an internet connection.

the player could include:

- play and pause
- previous and next song
- shuffle
- a seek bar
- album artwork
- song title and artist
- automatic movement to the next song

i also have a larger Spotify catalog, so eventually Aty could show both kinds of music while being honest about what is actually available.

locally stored songs should be marked as playable inside Aty. Spotify-only songs should be marked differently, and selecting one could offer to open it in Spotify instead.

i don't want the dashboard to show every song like it is locally playable when it is not. offline music should stay genuinely offline, and Spotify can be the optional bigger catalog.

---

## what should still work offline

Aty should not become useless the second the internet goes away.

the clock, saved notes, calendar navigation, local settings, paired-device information, and packaged music should all be able to work locally.

weather, stocks, and online calendar data could start with sample or previously saved information. later, i could connect real services such as:

- AccuWeather for weather
- Financial Modeling Prep for stock prices
- Google Calendar for events
- Google Tasks for notes or tasks

all of those should be optional.

also, none of my private API keys or account stuff should end up sitting in the public code because that would be a pretty terrible surprise later. all of that needs to stay stored privately on my own device.

---

## remembering my setup

i want Aty to feel familiar every time it opens, so it should remember the things i change.

that could include:

- the selected date
- where i was in the calendar
- edited notes
- the selected song
- the music position
- shuffle and playback settings
- display preferences
- custom shortcut settings
- the paired Mac

it does not need to restore every tiny temporary screen forever, but it should not act like i have never used it before every time the Fire TV restarts.

---

## how it connects to the rest of Marki

Aty is only one part of the whole thing.

the physical Marki device can handle the close-up stuff: the little display, status, face animations, timer, LEDs, buzzer, and whatever physical controls i eventually add.

the Mac companion can handle approved actions that actually need macOS.

the Fire TV Stick can handle the large dashboard that i can see and control from farther away.

so the setup could eventually look something like this:

```text
small Marki hardware  ←→  Mac companion  ←→  Aty on the Fire TV
  close-up feedback       approved actions       big dashboard
```

they do not all need to be connected for every feature to work. Aty should still be able to show local information and play local music without the Mac, and Marki should still be able to do its basic hardware things without a TV.

but when everything is together, it should feel like one personal system instead of three unrelated projects.

---

## platforms

the two parts i actually care about building first are:

- **Amazon Fire TV / Android TV:** the large dashboard and remote control
- **macOS:** the dashboard when i am using it directly and the companion that opens approved Mac apps

the dashboard idea could also work on a tablet or computer later. Windows and Linux might be possible eventually, but i don't need to make every platform at the same time.

the Fire TV side matters because that is what makes the whole idea portable. i can bring a very small stick and turn an available TV into the big screen part of Marki.

---

## how i want to build it

i would probably do it in stages because trying to build the dashboard, Mac connection, music player, online accounts, and hardware communication all at once sounds like a very good way to finish none of them.

1. recreate the dashboard design and make it scale correctly on a TV
2. make every card and button work with a Fire TV remote
3. add local notes, calendar behavior, and saved settings
4. add real offline MP3 playback
5. build the small Mac companion
6. add secure pairing over local Wi-Fi
7. test every allowed launcher action
8. connect optional live weather, stocks, and Google data
9. test it on an actual physical Fire TV Stick
10. eventually connect it more closely with the physical Marki hardware

right now, the Fire TV project exists, but it is still at the starter-app stage. the full dashboard, pairing system, music player, and Mac controls are the direction i am building toward, not finished features that i am pretending already work.

---

## the actual goal

the goal is bigger than just making another dashboard app.

i want Marki to be a personal desktop partner that can come with me, and Aty is the part that helps the idea move beyond my normal desk.

it combines three main things:

- a personal information display
- an offline music player
- a visual remote control for my Mac

but more than that, it is supposed to make a random available screen feel like part of my own setup.

i plug in the Fire TV Stick, open Aty, connect to my Mac, and i have my clock, notes, music, shortcuts, and controls in one place.

the physical Marki can still sit next to me and be the little companion. Aty becomes the bigger control panel behind it.

that is basically what i want the whole project to become: not just one gadget that only works on one desk, but a small system i can carry with me and use to make almost anywhere feel ready for me to work.
