## Alchitry Au + Hd + Io Combined Constraint Notes

This project uses a modified Alchitry Au + Io XDC with all Io-board pin definitions that conflict with the Alchitry Hd HDMI board removed.

The remaining Io-board features available to the FPGA are:

### Available LEDs

The following Io-board LED outputs are still available:

- `io_led[0][6]`
- `io_led[0][7]`
- `io_led[1][5]`
- `io_led[2][0]`
- `io_led[2][1]`
- `io_led[2][2]`
- `io_led[2][3]`
- `io_led[2][4]`
- `io_led[2][5]`
- `io_led[2][6]`
- `io_led[2][7]`

Total available Io-board LEDs: **11**

### Available DIP Switches

The following Io-board DIP switch inputs are still available:

- `io_dip[1][0]`
- `io_dip[1][1]`
- `io_dip[1][2]`
- `io_dip[1][3]`
- `io_dip[1][4]`
- `io_dip[1][5]`
- `io_dip[1][6]`
- `io_dip[1][7]`
- `io_dip[2][0]`
- `io_dip[2][1]`
- `io_dip[2][2]`
- `io_dip[2][3]`
- `io_dip[2][4]`
- `io_dip[2][5]`
- `io_dip[2][6]`
- `io_dip[2][7]`

Total available DIP switches: **16**

### Available Push Buttons

All five Io-board push buttons are still available:

- `io_button[0]`
- `io_button[1]`
- `io_button[2]`
- `io_button[3]`
- `io_button[4]`

Total available buttons: **5**

### Available Seven-Segment Display Signals

The multiplexed seven-segment display control signals are still available.

Digit/select lines:

- `io_select[0]`
- `io_select[1]`
- `io_select[2]`
- `io_select[3]`

Segment lines:

- `io_segment[0]`
- `io_segment[1]`
- `io_segment[2]`
- `io_segment[3]`
- `io_segment[4]`
- `io_segment[5]`
- `io_segment[6]`
- `io_segment[7]`

Total available seven-segment signals: **4 digit selects + 8 segment lines**

### Summary

After removing HDMI-conflicting pins, the remaining usable Io-board interface is:

| Feature | Available Count |
|---|---:|
| Io LEDs | 11 |
| DIP switches | 16 |
| Push buttons | 5 |
| Seven-segment digit selects | 4 |
| Seven-segment segment lines | 8 |
| Total constrained Io signals | 44 |

This is enough for a useful combined HDMI + front-panel debug setup:

- DIP switches can select video modes, colors, test patterns, or debug options.
- Buttons can reset counters, advance modes, pause animation, or step state machines.
- LEDs can mirror internal state, frame counters, mode bits, lock status, or debug flags.
- The seven-segment display can show the current mode, frame count, error code, or simple hex/debug values.

All remaining Io signals in this XDC use `LVCMOS33`.