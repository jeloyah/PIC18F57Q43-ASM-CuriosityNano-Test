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
    

        
here:
    goto here	    ; End program
    
END resetVect       