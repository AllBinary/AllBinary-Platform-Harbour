// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS MotionLaptopGameInputMapping INHERIT PCGameInputMapping
   MESSAGE initFields_MotionLaptopGameInputMapping METHOD jm1()
   MESSAGE jinit_MotionLaptopGameInputMapping_0 METHOD jm2()
   METHOD getDefault_0()
ENDCLASS

CREATE CLASS MotionLaptopGameInputMapping_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MotionLaptopGameInputMapping_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MotionLaptopGameInputMapping_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MotionLaptopGameInputMapping_jstatics
   RETURN Self

METHOD jm1() CLASS MotionLaptopGameInputMapping
   MotionLaptopGameInputMapping_jcls()
   RETURN Self

METHOD jm2() CLASS MotionLaptopGameInputMapping
   ::PCGameInputMapping:jinit_PCGameInputMapping_0()
   ::initFields_MotionLaptopGameInputMapping()
   RETURN Self

    
METHOD getDefault_0() CLASS MotionLaptopGameInputMapping
        RETURN MotionLaptopDefaultGameInputMapping():jinit_MotionLaptopDefaultGameInputMapping_0():getInputMapping_0()



