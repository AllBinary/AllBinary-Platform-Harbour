// Generated Code Do Not Modify
// package org.allbinary.logic.system.hardware.components.interfaces
#include "hbclass.ch"

CREATE CLASS EthernetInterface INHERIT JObject
   METHOD jinit_EthernetInterface_0()
ENDCLASS

CREATE CLASS EthernetInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION EthernetInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := EthernetInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS EthernetInterface_jstatics
   RETURN Self

METHOD jinit_EthernetInterface_0() CLASS EthernetInterface
   RETURN Self



