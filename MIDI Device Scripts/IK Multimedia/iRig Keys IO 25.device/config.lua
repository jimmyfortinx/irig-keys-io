-- IK Multimedia iRig Keys I/O 25
-- Control surface script for GarageBand / Logic Pro (native on Apple silicon).
-- MIDI map captured from the device and from IK's 2017 Intel-only plug-in:
--   knobs 1-4 = CC 12-15, knobs 5-8 (ALT) = CC 16-19, relative two's complement
--   DATA encoder = CC 22 (relative), DATA push = CC 23 (one 127 then 0 per press)
--   transport (ALT off): EDIT toggles Play CC 118 / Stop CC 117, PRESET toggles
--   Record CC 119 / Stop CC 117 (the toggle state lives in the device). ALT+EDIT opens
--   the device's GLObal menu, ALT+PRESET its preset reCalL. CC 111/114/116 come from
--   IK's plug-in, trigger unknown.
--   PROG strip (ALT) sends Program Change; OCT strip shifts octave inside the device.
--   pads = notes 36-49 on channel 1, VOLUME is analog (audio out only, no MIDI)
-- The iRig resets itself (USB disconnect) when GarageBand sends it control feedback
-- (the new value of each knob). controller_midi_out drops all of it. Note: an unknown
-- outport name does NOT disable feedback, GarageBand falls back to another port.
-- Auto Assign links an item to the GarageBand key command with the same name
-- ('Rewind', 'Forward', 'Go to Beginning', 'Play', ...), so item names matter.

-- DATA becomes song navigation: turning it moves the playhead one bar per detent.
-- The relative CC 22 is rewritten into the CC of the Rewind or Forward item.
function controller_midi_in(midiEvent, portName)
	if midiEvent[0] == 0xB0 and midiEvent[1] == 0x16 then
		if midiEvent[2] == 0 then
			return {midi={}}	-- no movement
		elseif midiEvent[2] < 0x40 then
			return {midi={0xB0,0x72,0x7F}}	-- clockwise: Forward
		else
			return {midi={0xB0,0x6F,0x7F}}	-- counter-clockwise: Rewind
		end
	end
	return nil	-- pass everything else unchanged
end

-- Every MIDI event GarageBand wants to send to the device goes through here.
-- The iRig has no LEDs or motorized controls, so send nothing.
function controller_midi_out(midiEvent, name, valueString, color)
	return {midi={}}
end

function controller_info()
	return {
		model = 'iRig Keys IO 25',
		manufacturer = 'IK Multimedia',
		items = {
			{name='Pitch Bend', label='Pitch', objectType='Wheel', midi={0xE0,MIDI_MSB,MIDI_LSB}},
			{name='Modulation', label='Mod', objectType='Wheel', midi={0xB0,0x01,MIDI_LSB}},
			{name='Keyboard', label='iRig Keys IO 25', objectType='Keyboard', midiType='Keyboard', startKey=48, numberKeys=25, midi={0x90,MIDI_Wildcard,MIDI_Wildcard}},
			{name='Sustain Pedal', label='Sustain', objectType='Sustain Pedal', midiType='Momentary', midi={0xB0,0x40,MIDI_LSB}},

			-- Knobs 1-4, then 5-8 with ALT
			{name='Knob 1', label='1', objectType='Knob', midiType='Relative2C', midi={0xB0,0x0C,MIDI_LSB}},
			{name='Knob 2', label='2', objectType='Knob', midiType='Relative2C', midi={0xB0,0x0D,MIDI_LSB}},
			{name='Knob 3', label='3', objectType='Knob', midiType='Relative2C', midi={0xB0,0x0E,MIDI_LSB}},
			{name='Knob 4', label='4', objectType='Knob', midiType='Relative2C', midi={0xB0,0x0F,MIDI_LSB}},
			{name='Knob 5', label='5', objectType='Knob', midiType='Relative2C', midi={0xB0,0x10,MIDI_LSB}},
			{name='Knob 6', label='6', objectType='Knob', midiType='Relative2C', midi={0xB0,0x11,MIDI_LSB}},
			{name='Knob 7', label='7', objectType='Knob', midiType='Relative2C', midi={0xB0,0x12,MIDI_LSB}},
			{name='Knob 8', label='8', objectType='Knob', midiType='Relative2C', midi={0xB0,0x13,MIDI_LSB}},

			-- DATA push (its turn is rewritten into Rewind/Forward by controller_midi_in)
			{name='Go to Beginning', label='DATA push', objectType='Button', midiType='Momentary', midi={0xB0,0x17,MIDI_LSB}},

			-- Transport
			{name='Rewind', label='DATA left', objectType='Button', midiType='Single', midi={0xB0,0x6F,MIDI_LSB}},
			{name='Forward', label='DATA right', objectType='Button', midiType='Single', midi={0xB0,0x72,MIDI_LSB}},
			{name='Record Stop', label='Record Stop', objectType='Button', midiType='Momentary', midi={0xB0,0x74,MIDI_LSB}},
			{name='Stop', label='EDIT/PRESET', objectType='Button', midiType='Momentary', midi={0xB0,0x75,MIDI_LSB}},
			{name='Play', label='EDIT', objectType='Button', midiType='Momentary', midi={0xB0,0x76,MIDI_LSB}},
			{name='Record', label='PRESET', objectType='Button', midiType='Momentary', midi={0xB0,0x77,MIDI_LSB}},

			-- Pads, in the order they were tapped
			{name='Pad 1', label='P1', objectType='Drumpad', midiType='Note', midi={0x90,0x24,MIDI_LSB}},
			{name='Pad 2', label='P2', objectType='Drumpad', midiType='Note', midi={0x90,0x26,MIDI_LSB}},
			{name='Pad 3', label='P3', objectType='Drumpad', midiType='Note', midi={0x90,0x28,MIDI_LSB}},
			{name='Pad 4', label='P4', objectType='Drumpad', midiType='Note', midi={0x90,0x2A,MIDI_LSB}},
			{name='Pad 5', label='P5', objectType='Drumpad', midiType='Note', midi={0x90,0x2E,MIDI_LSB}},
			{name='Pad 6', label='P6', objectType='Drumpad', midiType='Note', midi={0x90,0x2B,MIDI_LSB}},
			{name='Pad 7', label='P7', objectType='Drumpad', midiType='Note', midi={0x90,0x2F,MIDI_LSB}},
			{name='Pad 8', label='P8', objectType='Drumpad', midiType='Note', midi={0x90,0x31,MIDI_LSB}},
		}
	}
end
