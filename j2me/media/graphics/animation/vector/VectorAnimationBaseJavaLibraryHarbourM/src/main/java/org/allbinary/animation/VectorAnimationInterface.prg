// Generated Code Do Not Modify
// package org.allbinary.animation
#include "hbclass.ch"

CREATE CLASS VectorAnimationInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_VectorAnimationInterface_0()
   METHOD getPoints_1(l_frame)
ENDCLASS

CREATE CLASS VectorAnimationInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION VectorAnimationInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := VectorAnimationInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS VectorAnimationInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS VectorAnimationInterface
   RETURN " IndexedAnimationInterface ColorCompositeInterface " + ::JObject:jifaces()

METHOD jinit_VectorAnimationInterface_0() CLASS VectorAnimationInterface
   RETURN Self

    
METHOD getPoints_1(l_frame) CLASS VectorAnimationInterface
   Break( JR_AbstractMethod( "getPoints" ) )
   RETURN NIL



