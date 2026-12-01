// Generated Code Do Not Modify
// package org.allbinary.logic.system.hardware.components.interfaces
#include "hbclass.ch"

CREATE CLASS MonitorInterface INHERIT JObject
   METHOD jinit_MonitorInterface_0()
ENDCLASS

CREATE CLASS MonitorInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MonitorInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MonitorInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MonitorInterface_jstatics
   RETURN Self

METHOD jinit_MonitorInterface_0() CLASS MonitorInterface
   RETURN Self



