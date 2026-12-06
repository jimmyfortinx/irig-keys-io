# iRig Keys I/O for GarageBand on Apple silicon

IK Multimedia's control surface plug-in for the iRig Keys I/O is Intel-only (2017) and uses
an old plug-in API that current GarageBand no longer loads. This repo replaces it with a
**MIDI Device Script** (Lua), the mechanism GarageBand and Logic Pro use for their built-in
controller support. It is plain text, so it needs no code signing and runs natively.

## Install

```sh
./install.sh
```

It copies the script to `~/Music/Audio Music Apps/MIDI Device Scripts/IK Multimedia/`.
Restart GarageBand and click **Auto Assign** when it asks.

## What works

| Control | MIDI | In GarageBand |
|---|---|---|
| Knobs 1-4, 5-8 (ALT) | CC 12-19, relative | Smart Controls |
| EDIT | CC 118 / CC 117 (toggle) | Play / Stop |
| PRESET | CC 119 / CC 117 (toggle) | Record / Stop |
| PITCH, MOD (ALT) strips | Pitch bend, CC 1 | Pitch bend, modulation |
| Pads | Notes 36-49 | Notes |
| DATA turn | CC 22 relative, rewritten to Rewind / Forward | Playhead one bar back / forward |
| DATA push | CC 23 | Go to Beginning |
| PROG strip (ALT) | Program Change, rewritten to track steps | Select track N (0 = first track) |
| VOLUME (ALT + DATA), OCT strip | none (inside the device) | n/a |

## Known limits

- The EDIT/PRESET play state lives in the keyboard. If you stop playback with the mouse,
  the next EDIT press sends Stop, so press it twice.
- The iRig resets itself (USB disconnect) when it receives control feedback (the new value
  of a knob). `controller_midi_out` drops every outgoing event. An unknown `outport` name
  does not work for this: GarageBand falls back to another port.
- Auto Assign links an item to the GarageBand key command with the same name, so item
  names matter. After renaming items, run Auto Assign again.

## License

[MIT](LICENSE)
