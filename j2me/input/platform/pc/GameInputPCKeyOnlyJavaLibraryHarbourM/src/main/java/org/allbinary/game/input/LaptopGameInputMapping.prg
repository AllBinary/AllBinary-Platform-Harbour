// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS LaptopGameInputMapping INHERIT PCGameInputMapping
   METHOD initFields_LaptopGameInputMapping()
   METHOD jinit_LaptopGameInputMapping_0()
   METHOD getDefault_0()
ENDCLASS

CREATE CLASS LaptopGameInputMapping_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LaptopGameInputMapping_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LaptopGameInputMapping_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LaptopGameInputMapping_jstatics
   RETURN Self

METHOD initFields_LaptopGameInputMapping() CLASS LaptopGameInputMapping
   LaptopGameInputMapping_jcls()
   RETURN Self

METHOD jinit_LaptopGameInputMapping_0() CLASS LaptopGameInputMapping
   ::PCGameInputMapping:jinit_PCGameInputMapping_0()
   ::initFields_LaptopGameInputMapping()
   RETURN Self

    
METHOD getDefault_0() CLASS LaptopGameInputMapping
        RETURN LaptopDefaultGameInputMapping():jinit_LaptopDefaultGameInputMapping_0():getInputMapping_0()



