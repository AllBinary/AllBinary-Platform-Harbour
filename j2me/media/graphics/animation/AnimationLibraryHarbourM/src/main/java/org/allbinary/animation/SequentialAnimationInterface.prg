// Generated Code Do Not Modify
// package org.allbinary.animation
#include "hbclass.ch"

CREATE CLASS SequentialAnimationInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_SequentialAnimationInterface_0 METHOD jm1()
   METHOD getSize_0()
   METHOD previousFrame_0()
ENDCLASS

CREATE CLASS SequentialAnimationInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SequentialAnimationInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SequentialAnimationInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SequentialAnimationInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS SequentialAnimationInterface
   RETURN " AnimationInterface SequenceInterface " + ::JObject:jifaces()

METHOD jm1() CLASS SequentialAnimationInterface
   RETURN Self

    
METHOD getSize_0() CLASS SequentialAnimationInterface
   Break( JR_AbstractMethod( "getSize" ) )
   RETURN NIL

    
METHOD previousFrame_0() CLASS SequentialAnimationInterface
   Break( JR_AbstractMethod( "previousFrame" ) )
   RETURN NIL



