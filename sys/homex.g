; homex.g
; called to home the X axis
;

var Xsensorless = 22							; SLH sensitivity for X
var Xstall = 127								; Stall sensitivity for X

M569 P0 S1 D3 V80								; switch stealthchop for homing

M150 E0 R255 U0 B255 P{global.LedBrightness} S10; cyan
G91												; Use relative moves

if !move.axes[1].homed
	G1 H2 Z3.00 F3600							; Move Z +3mm if not homed

G1 H2 X0.01 F3600								; move X a bit to enable
M400											; Wait for stop
M913 X50 Y50									; Lower X/Y power
G4 P200											; Delay to ensure settings are made

M915 X S0 H200 F0 R0							; Configure stall detect
M574 X1 S3										; Configure X endstop
G4 P200											; Delay to allow TMC to detect stopped state
G1 H1 X10 F{global.HomingFeedrate}				; back away from endstop
M400
M915 X S{var.Xsensorless} H200 F0 R0			; Configure stall detect
G4 P200
G1 H1 X-230 F{global.HomingFeedrate}			; Move towards endstop until it stalls
M400											; Wait until all stopped
M915 X S0 H200 F0 R0							; Configure stall detect
G4 P200											; Delay to ensure settings are made
G1 H1 X10 F{global.HomingFeedrate}				; back away from endstop
M400
M915 X S{var.Xsensorless} H200 F0 R0			; Configure stall detect
G4 P200
G1 H1 X-230 F{global.HomingFeedrate}			; Move towards endstop until it stalls
M915 X S{var.Xstall} H200 F1 R0					; Report any stalls
G1 X1 F1000										; Move away from stop and clear stall

;G1 H2 Z-3 F4800								; Return Z to original position
M913 X100 Y100									; back to full power
G90												; Absolute positioning

M569 P0 S1 D2									; switch back to spreadycle
M150 E0 R255 U192 B128 P{global.LedBrightness} S10; restore white leds
