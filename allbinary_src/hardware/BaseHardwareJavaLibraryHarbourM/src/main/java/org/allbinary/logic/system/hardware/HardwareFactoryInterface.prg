// Generated Code Do Not Modify
// package org.allbinary.logic.system.hardware
#include "hbclass.ch"

CREATE CLASS HardwareFactoryInterface INHERIT JObject
   METHOD jinit_HardwareFactoryInterface_0()
ENDCLASS

CREATE CLASS HardwareFactoryInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HardwareFactoryInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HardwareFactoryInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HardwareFactoryInterface_jstatics
   RETURN Self

METHOD jinit_HardwareFactoryInterface_0() CLASS HardwareFactoryInterface
   RETURN Self



