PROCESSOR 18F57Q43
    
#include <xc.inc>


PSECT var,class=RAM,space=SPACE_DATA,noexec
; No variables are required in this program
    
PSECT resetVect,class=CODE,space=SPACE_CODE,reloc=2
resetVect:
    
    
    goto main	; Goto main program


PSECT code,class=CODE,space=SPACE_CODE,reloc=2

main:
    movlb 4	    ; Bank 4 (SFRs are located in bank 4)
    
    clrf LATF,1	    ; Clear LATF
    clrf ANSELF,1   ; Pins as digital I/O
    movlw 00h
    movwf TRISF,1   ; Pins are outputs
    
    clrf LATB,1	    ; Clear LATF
    clrf ANSELB,1   ; Pins as digital I/O
    movlw 10h
    movwf WPUB,1    ; Enable Rpull-up for RB4
    movlw 10h
    movwf TRISB,1   ; RB4 as input, RB7:RB5 and RB3:RB0 as outputs

Read_RB4:
    btfsc PORTB,4,1 ; if RB4 = '0', skip next instruction
    goto  LED0_ON   ; Branch to LED0_ON
    goto  LED0_OFF  ; Branch to LED0_OFF
    
LED0_ON:
    movlw 00h	    
    movwf LATF,1    ; Turn on LED0 on RF3
    goto Read_RB4
    
LED0_OFF:
    movlw 08h
    movwf LATF,1    ; Turn off LED0 on RF3
    goto Read_RB4
        
here:
    goto here	    ; End program
    
END resetVect       
