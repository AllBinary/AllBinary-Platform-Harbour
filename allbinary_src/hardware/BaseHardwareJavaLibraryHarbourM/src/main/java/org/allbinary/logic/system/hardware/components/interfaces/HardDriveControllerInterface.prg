// Generated Code Do Not Modify
// package org.allbinary.logic.system.hardware.components.interfaces
#include "hbclass.ch"

CREATE CLASS HardDriveControllerInterface INHERIT JObject
   MESSAGE jinit_HardDriveControllerInterface_0 METHOD jm1()
ENDCLASS

CREATE CLASS HardDriveControllerInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HardDriveControllerInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HardDriveControllerInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HardDriveControllerInterface_jstatics
   RETURN Self

METHOD jm1() CLASS HardDriveControllerInterface
   RETURN Self



