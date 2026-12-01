// Generated Code Do Not Modify
// package org.allbinary.animation
#include "hbclass.ch"

CREATE CLASS RotationAnimationInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_RotationAnimationInterface_0()
   METHOD getAngleInfoP_0()
   METHOD nextRotation_0()
   METHOD previousRotation_0()
ENDCLASS

CREATE CLASS RotationAnimationInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RotationAnimationInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RotationAnimationInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RotationAnimationInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS RotationAnimationInterface
   RETURN " IndexedAnimationInterface DirectionalInterface " + ::JObject:jifaces()

METHOD jinit_RotationAnimationInterface_0() CLASS RotationAnimationInterface
   RETURN Self

    
METHOD getAngleInfoP_0() CLASS RotationAnimationInterface
   Break( JR_AbstractMethod( "getAngleInfoP" ) )
   RETURN NIL

    
METHOD nextRotation_0() CLASS RotationAnimationInterface
   Break( JR_AbstractMethod( "nextRotation" ) )
   RETURN NIL

    
METHOD previousRotation_0() CLASS RotationAnimationInterface
   Break( JR_AbstractMethod( "previousRotation" ) )
   RETURN NIL



