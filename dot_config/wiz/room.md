# Room

Shaped like a lowercase b: a small square nook opening onto a bigger square main room, their left walls in line. "Top" is the nook's end, "bottom" the main room's far wall.

```
  +---------+
  |  nook   |
  |  (1)    |
  |  bed    +--door--------------+
  |                             |
  |     (A)            (B)      |
  |                             |
  |     (C)            (D)      |
  |            you              |
  |         [desk (S)]          |
  +=========window==============+
```

- Nook: open to the main room; the bed is here.
- Door: the main room's top wall, at its centre, near the nook.
- Desk: since 2026-12-01, against the window wall at its centre, between C and D; sitting at it you face the window (assumed, not yet confirmed), with C on your left, D on your right, A and B behind you. Dark wood top on a black frame, black mesh chair. On it: a curved monitor with a light bar on top (the keyboard's task light) and an LED strip (S) on its back, a Mac mini, a speaker, a split keyboard.
- Window: the whole bottom wall, so daylight comes from in front of someone at the desk, behind the monitor. A glass door to a balcony near its middle behind a white sheer curtain, dark blackout curtains over the rest.
- Air conditioner: high on the left wall, near the window end.
- No TV.
- Surfaces: white walls and ceiling, light wood floor. Each bulb washes the nearby walls in its own colour, so a wall takes on the colour of the bulb nearest it: the curtain behind the monitor shows the strip's colour, with C's to its left and D's to its right. Lights A and B, behind the desk chair, can reflect in the screen.
- Seen on a phone camera, saturated blue overwhelms the room and pink comes out purple.

## Lights (by MAC; the router may change IPs)

| Spot | MAC | Where |
|---|---|---|
| 1 | 9877d5a823e6 | nook ceiling, over the bed |
| A | 9877d5a82554 | main room, top-left quarter, by the nook's opening |
| B | 9877d5a8202c | main room, top-right quarter, by the door |
| C | 9877d5a82584 | main room, bottom-left quarter, by the window |
| D | 9877d5a8213e | main room, bottom-right quarter, by the window, right of the desk |
| S | cc408570c5fe | LED strip on the back of the monitor, shining onto the curtain (added 2026-12-01) |

The four main-room lights are recessed ceiling downlights spread evenly over it; since the desk moved, none is right over it: C and D flank it. Spots 1 and A-D are WiZ colour bulbs (RGB, and white from 2200 to 6500 K); S is a WiZ colour LED strip (ESP20_SHRGB_01ABI) whose white runs only from 2700 to 6500 K: it ignores 2200k or 2400k, so give it 2700k for its warmest white, or an RGB colour. The user asked for it warmer than 2700k, then for orange: it shows `orange` (#ff6400) in every preset but `white`, `night` and `cozy`. On 2026-12-01 the user put it on WiZ's Cozy scene in the app and asked for that in `cozy`: there it plays `scene:cozy` (an animation of warm tones) at 75%. Two photos (2026-11-30, studio on) confirmed D and B.
