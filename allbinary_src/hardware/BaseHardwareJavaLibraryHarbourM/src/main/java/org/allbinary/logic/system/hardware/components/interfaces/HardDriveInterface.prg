// Generated Code Do Not Modify
// package org.allbinary.logic.system.hardware.components.interfaces
#include "hbclass.ch"

CREATE CLASS HardDriveInterface INHERIT JObject
   METHOD jinit_HardDriveInterface_0()
ENDCLASS

CREATE CLASS HardDriveInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HardDriveInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HardDriveInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HardDriveInterface_jstatics
   RETURN Self

METHOD jinit_HardDriveInterface_0() CLASS HardDriveInterface
   RETURN Self



