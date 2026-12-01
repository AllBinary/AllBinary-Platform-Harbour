// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS NormalJ2MEGameInputMapping INHERIT J2MEGameInputMapping
   MESSAGE initFields_NormalJ2MEGameInputMapping METHOD jm1()
   METHOD jinit_NormalJ2MEGameInputMapping_0()
   METHOD getDefault_0()
ENDCLASS

CREATE CLASS NormalJ2MEGameInputMapping_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION NormalJ2MEGameInputMapping_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NormalJ2MEGameInputMapping_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NormalJ2MEGameInputMapping_jstatics
   RETURN Self

METHOD jm1() CLASS NormalJ2MEGameInputMapping
   NormalJ2MEGameInputMapping_jcls()
   RETURN Self

METHOD jinit_NormalJ2MEGameInputMapping_0() CLASS NormalJ2MEGameInputMapping
   ::J2MEGameInputMapping:jinit_J2MEGameInputMapping_0()
   ::initFields_NormalJ2MEGameInputMapping()
   RETURN Self

    
METHOD getDefault_0() CLASS NormalJ2MEGameInputMapping
        RETURN NormalJ2MEDefaultGameInputMapping():jinit_NormalJ2MEDefaultGameInputMapping_0():getInputMapping_0()



