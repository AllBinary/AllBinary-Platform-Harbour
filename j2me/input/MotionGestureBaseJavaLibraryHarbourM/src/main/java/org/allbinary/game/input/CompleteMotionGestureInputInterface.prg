// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS CompleteMotionGestureInputInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_CompleteMotionGestureInputInterface_0 METHOD jm1()
ENDCLASS

CREATE CLASS CompleteMotionGestureInputInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CompleteMotionGestureInputInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CompleteMotionGestureInputInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CompleteMotionGestureInputInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS CompleteMotionGestureInputInterface
   RETURN " NamedInterface " + ::JObject:jifaces()

METHOD jm1() CLASS CompleteMotionGestureInputInterface
   RETURN Self



