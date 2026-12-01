// Generated Code Do Not Modify
// package org.allbinary.animation
#include "hbclass.ch"

CREATE CLASS SequentialAnimationInterfaceComp_422074ae4b INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_SequentialAnimationInterfa_72e626c4a1 METHOD jm1()
ENDCLASS

CREATE CLASS SequentialAnimationInterfaceComp_422074ae4b_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SequentialAnimationInterfaceComp_422074ae4b_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SequentialAnimationInterfaceComp_422074ae4b_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SequentialAnimationInterfaceComp_422074ae4b_jstatics
   RETURN Self

METHOD jifaces() CLASS SequentialAnimationInterfaceComp_422074ae4b
   RETURN " IndexedAnimationInterfaceCompositeInterface " + ::JObject:jifaces()

METHOD jm1() CLASS SequentialAnimationInterfaceComp_422074ae4b
   RETURN Self



