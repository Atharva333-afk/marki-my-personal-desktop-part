# the handmade Marki animation

this folder has the full animation i made myself:

- [the complete 150-page animation PDF](marki-full-animation-150-pages.pdf)

yes, it really is 150 pages lol. each page is part of the sequence, which is why this is more like the source for the animation than a normal video file.

after making the visual sequence, i started turning frames into 128 by 64 monochrome bitmap data so the little OLED could actually display them. that playback experiment is still code, so it stays in [`../../firmware/Animation test 1/`](../../firmware/Animation%20test%201/) instead of being dragged out of the firmware folder just because the code contains animation frames.

the basic path is:

```text
handmade visual frames
        ↓
150-page animation PDF
        ↓
128 × 64 OLED bitmap frames
        ↓
firmware plays them on Marki
```

the PDF is the creative source. the firmware version is the hardware experiment. keeping both connected but in their own folders makes way more sense than mixing a giant PDF into the same folder as Arduino code.
