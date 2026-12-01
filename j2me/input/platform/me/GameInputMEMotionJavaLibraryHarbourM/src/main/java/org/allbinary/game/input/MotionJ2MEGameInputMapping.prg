// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS MotionJ2MEGameInputMapping INHERIT J2MEGameInputMapping
   MESSAGE initFields_MotionJ2MEGameInputMapping METHOD jm1()
   METHOD jinit_MotionJ2MEGameInputMapping_0()
   METHOD getDefault_0()
ENDCLASS

CREATE CLASS MotionJ2MEGameInputMapping_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MotionJ2MEGameInputMapping_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MotionJ2MEGameInputMapping_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MotionJ2MEGameInputMapping_jstatics
   RETURN Self

METHOD jm1() CLASS MotionJ2MEGameInputMapping
   MotionJ2MEGameInputMapping_jcls()
   RETURN Self

METHOD jinit_MotionJ2MEGameInputMapping_0() CLASS MotionJ2MEGameInputMapping
   ::J2MEGameInputMapping:jinit_J2MEGameInputMapping_0()
   ::initFields_MotionJ2MEGameInputMapping()
   RETURN Self

    
METHOD getDefault_0() CLASS MotionJ2MEGameInputMapping
        RETURN MotionJ2MEDefaultGameInputMapping():jinit_MotionJ2MEDefaultGameInputMapping_0():getInputMapping_0()



