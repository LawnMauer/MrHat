; homey.g
; called to home the Y axis
;

var Ysensorless = 5								; SLH sensitivity for Y
var Ystall = 127								; Stall sensitivity for Y

M569 P1 S0 D3 V80								; switch stealthchop for homing

M150 E0 R128 U255 B0 P{global.LedBrightness} S10; orange
G91												; Relative positioning

if !move.axes[0].homed
	G1 H2 Z3.00 F3600							; Move Z +3mm if not homed

G1 H2 Y0.01 F3600								; move Y a bit to enable
M915 Y S30 H200 F0 R0							; Configure stall detect
M574 Y1 S3										; Configure X endstop
G4 P200											; Delay to ensure settings are made
G1 H1 Y10 F{global.HomingFeedrate}				; back away from endstop
M400
M915 Y S{var.Ysensorless} H200 F0 R0			; Configure stall detect
G4 P200
G1 H1 Y-230 F{global.HomingFeedrate}			; Move towards endstop until it stalls
M400											; Wait until all stopped
M915 Y S30 H200 F0 R0							; Configure stall detect
G4 P200											; Delay to ensure settings are made
G1 H1 Y10 F{global.HomingFeedrate}				; back away from endstop
M400
M915 Y S{var.Ysensorless} H200 F0 R0			; Configure stall detect
G4 P200
G1 H1 Y-230 F{global.HomingFeedrate}			; Move towards endstop until it stalls
M915 Y S{var.Ystall} H200 F1 R0					; Stall value during prints
G1 Y1 F1000										; Move away from stop and clear stall


;G1 H2 Z-3 F4800								; Return Z to original position
M913 X100 Y100									; back to full power
G90												; Absolute positioning

M569 P1 S0 D2									; switch back to spreadcycle


M150 E0 R255 U192 B128 P{global.LedBrightness} S10; restore white leds
