// Generated Code Do Not Modify
// package org.allbinary.logic.system.hardware.components.interfaces
#include "hbclass.ch"

CREATE CLASS FireWireInterface INHERIT JObject
   METHOD jinit_FireWireInterface_0()
ENDCLASS

CREATE CLASS FireWireInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION FireWireInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FireWireInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FireWireInterface_jstatics
   RETURN Self

METHOD jinit_FireWireInterface_0() CLASS FireWireInterface
   RETURN Self



