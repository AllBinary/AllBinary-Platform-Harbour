// Generated Code Do Not Modify
// package org.allbinary.animation.special
#include "hbclass.ch"

CREATE CLASS SpecialAnimationInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_SpecialAnimationInterface_0()
   METHOD setLastFrame_0()
   METHOD isComplete_0()
ENDCLASS

CREATE CLASS SpecialAnimationInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SpecialAnimationInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SpecialAnimationInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SpecialAnimationInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS SpecialAnimationInterface
   RETURN " IndexedAnimationInterface " + ::JObject:jifaces()

METHOD jinit_SpecialAnimationInterface_0() CLASS SpecialAnimationInterface
   RETURN Self

    
METHOD setLastFrame_0() CLASS SpecialAnimationInterface
   Break( JR_AbstractMethod( "setLastFrame" ) )
   RETURN NIL

    
METHOD isComplete_0() CLASS SpecialAnimationInterface
   Break( JR_AbstractMethod( "isComplete" ) )
   RETURN NIL



