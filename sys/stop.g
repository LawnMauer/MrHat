; stop.g
; called by M0
;

M150 E0 R0 U255 B0 P{global.LedBrightness} S10  ; green

M106 P0 S0								        ; layer fan off
M220 S100								        ; reset speed factor to 100%
M221 D0 S100							        ; reset extrude factor to 100%

G1 E-2 F3600							        ; retract 2mm before parking

G1 X-19 Y200                                     ; park toolhead

G10 P0 S-273.1	                                ; turn off T0
M144
M140 S-273.1	                                ; turn off bed heater
M84										        ; turn off steppers

; restore led to white
G4 S3									        ; wait 3s
M150 E0 R255 U192 B128 P{global.LedBrightness} S10; white
