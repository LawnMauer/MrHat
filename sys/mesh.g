; mesh creation

M150 R0 U255 B255 P{global.LedBrightness}	; purple

M561										; clear any bed transform
G29 S0										; probe bed

G1 X-5 Y-5 F6000							;park XY to -5

M150 R255 U255 B255 P{global.LedBrightness}	; white
