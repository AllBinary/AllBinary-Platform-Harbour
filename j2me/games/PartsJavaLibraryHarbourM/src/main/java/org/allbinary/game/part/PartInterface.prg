// Generated Code Do Not Modify
// package org.allbinary.game.part
#include "hbclass.ch"

CREATE CLASS PartInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_PartInterface_0()
ENDCLASS

CREATE CLASS PartInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PartInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PartInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PartInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS PartInterface
   RETURN " PaintableInterface AnimationInterfaceCompositeInterface " + ::JObject:jifaces()

METHOD jinit_PartInterface_0() CLASS PartInterface
   RETURN Self



