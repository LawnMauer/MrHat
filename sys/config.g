; Configuration file for BTT SKR 2 (firmware version 3)
; executed by the firmware on start-up
;

; General preferences
G90                                                     ; send absolute coordinates...
M83                                                     ; ...but relative extruder moves
M555 P2                                                 ; marlin compat mode for BTT TFT
M550 P"Mr Hat"                                          ; set printer name

; Global variables
if !exists(global.LedBrightness)
  global LedBrightness=127                              ; 0-255 leds brightness

if !exists(global.HomingFeedrate)
  global HomingFeedrate=2400                            ; X/Y homing feedrate

; Network
;M551 P"azerty"                                         ; set password
M552 S1                                                 ; enable network
M586 P0 S1                                              ; enable HTTP
M586 P1 S0                                              ; disable FTP
M586 P2 S0                                              ; disable Telnet

; Drives
M569 P0 S1 D2	                                          ; physical drive 0 goes forwards using default driver timings
M569 P1 S0 D2   										                    ; physical drive 1 goes backwards using default driver timings
M569 P2 S0 D3 V80										                    ; physical drive 2 goes backwards using default driver timings
M569 P3 S0 D3 V80										                    ; physical drive 3 goes backwards using default driver timings
M569 P124.0 S1 D2   								                    ; physical drive 124.0 goes forwards using default driver timings
M584 X0 Y1 Z2:3 E124.0                                  ; set drive mapping
M350 X16 Y16 Z16 E16 I1                                 ; configure microstepping with interpolation
M92 X100.00 Y100.00 Z400.00 E690.00                     ; set steps per mm
M566 X1200.00 Y1200.00 Z60.00 E300.00                   ; set maximum instantaneous speed changes (mm/min)
M203 X9000.00 Y9000.00 Z180.00 E7200.00                 ; set maximum speeds (mm/min)
M201 X1000.0 Y1000.0 Z100.00 E3000.00                   ; set accelerations (mm/s^2)
M201.1 X100.0 Y100.0 Z100.0 E3000.0                     ; accelerations for special moves (stall/sensorless homing)
M906 X1200 Y1200 Z1000 E1200 I30                        ; set motor currents (mA) and motor idle factor in per cent
M84 S30                                                 ; Set idle timeout

; Axis Limits
M208 X-20 Y-15 Z0 S1                                    ; set axis minima
M208 X220 Y220 Z240 S0                                  ; set axis maxima

; Endstops
M574 X1 S3                                              ; configure sensorless endstop for low end on X
M574 Y1 S3                                              ; configure sensorless endstop for low end on Y

; Z-Probe
M950 S0 C"124.io0.out"                                  ; create servo pin 0 for BLTouch
M558 P9 C"^124.io0.in" H5 F300 T5000 A5 S0.03           ; set Z probe type to bltouch and the dive height + speeds
G31 P250 X36 Y0 Z1.62                                   ; set Z probe trigger value, offset and trigger height
M557 X20:200 Y20:200 P5:5                               ; define mesh grid
M671 X20:200:20:200 Y20:20:200:200 S0.5                 ; bed screws position

; Heaters
M308 S0 P"bedtemp" Y"thermistor" T100000 B4725 C7.06e-8 ; configure sensor 0 as thermistor on pin bedtemp
M950 H0 C"bed" T0                                       ; create bed heater output on bed and map it to sensor 0
M307 H0 B0 S1.00                                        ; disable bang-bang mode for the bed heater and set PWM limit
M140 H0                                                 ; map heated bed to heater 0
M143 H0 S100                                            ; set temperature limit for heater 0 to 100C

;RRF36 pt1000
M308 S1 P"124.temp0" Y"pt1000" T100000 B4092 R1000      ; configure sensor 124.e0temp as thermistor on pin e0temp 
M950 H1 C"124.out0" T1                                  ; create nozzle heater output on 124.e0heat and map it to sensor 1
M307 H1 B0 S1.00                                        ; disable bang-bang mode for heater  and set PWM limit
M143 H1 S300                                            ; set temperature limit for heater 1 to 300C

; Fans
M950 F0 C"124.out2" Q50                                 ; create fan 0 on pin fan0 and set its frequency
M106 P0 C"Part-Cooling Fan" S0 H-1                      ; set fan 0 value. Thermostatic control is turned off

M950 F1 C"124.out1" Q50                                 ; create fan 1 on pin fan1 and set its frequency
M106 P1 C"Hotend Fan" S255 H1 T45                       ; set fan 1 value. Thermostatic control is turned on

; Tools
M563 P0 D0 H1 F0                                        ; define tool 0
G10 P0 X0 Y0 Z0                                         ; set tool 0 axis offsets
G10 P0 R0 S0                                            ; set initial tool 0 active and standby temperatures to 0C

; tft35
M575 P1 S2 B57600

; neopixel strip
M950 C"neopixel" E0 T1                                  ; define strip 0

; PA
M572 D0 S0.032

; Accelerometer and IS
;M955 P124.0                                             ; accelerometer on RRF-36 toolboard
M593 P"zvdd" F55 S0.1 L0.25


; Miscellaneous
T0                                                      ; select first tool
M150 E0 R255 U255 B255 P{global.LedBrightness} S10      ; turn neopixel leds white
M501                                                    ; read stored parameters in sys/config-override.g
