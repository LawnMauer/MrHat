; homez.g
; called to home the Z axis
;
M150 E0 R255 U255 B0 P{global.LedBrightness} S10; lime green


G91											    ; Relative positioning
G1 H2 Z2 F3600								    ; move Z up for clearance

G90											    ; Back to absolute positioning
G1 X74 Y110 F7000 		 					    ; Move to the center of the bed

; probing
G30					 						    ; Probe fast then slow

; raise hotend
G1 Z10 F3600								    ; lift Z to Z10 absolute position

M150 E0 R255 U192 B128 P{global.LedBrightness} S10; restore white leds
