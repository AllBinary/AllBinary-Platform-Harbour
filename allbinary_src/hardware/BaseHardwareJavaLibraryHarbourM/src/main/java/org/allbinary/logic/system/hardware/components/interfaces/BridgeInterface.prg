// Generated Code Do Not Modify
// package org.allbinary.logic.system.hardware.components.interfaces
#include "hbclass.ch"

CREATE CLASS BridgeInterface INHERIT JObject
   METHOD jinit_BridgeInterface_0()
ENDCLASS

CREATE CLASS BridgeInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BridgeInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BridgeInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BridgeInterface_jstatics
   RETURN Self

METHOD jinit_BridgeInterface_0() CLASS BridgeInterface
   RETURN Self



