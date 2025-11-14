; bed.g
; called to perform automatic bed compensation via G32
;

M561 ; clear any bed transform
G29  ; probe the bed and enable compensation
