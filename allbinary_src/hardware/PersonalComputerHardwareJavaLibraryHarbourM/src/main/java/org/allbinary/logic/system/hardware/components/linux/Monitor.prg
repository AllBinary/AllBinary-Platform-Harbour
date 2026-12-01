// Generated Code Do Not Modify
// package org.allbinary.logic.system.hardware.components.linux
#include "hbclass.ch"

CREATE CLASS Monitor INHERIT JObject
   VAR f_data
   METHOD initFields_Monitor()
   METHOD jifaces()
   METHOD jinit_Monitor_1(l_data)
   METHOD compareTo_1(l_componentInterface)
   METHOD toString_0()
ENDCLASS

CREATE CLASS Monitor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION Monitor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Monitor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Monitor_jstatics
   RETURN Self

METHOD initFields_Monitor() CLASS Monitor
   Monitor_jcls()
   RETURN Self

METHOD jifaces() CLASS Monitor
   RETURN " HardwareComponentInterface MonitorInterface " + ::JObject:jifaces()

    
METHOD jinit_Monitor_1(l_data) CLASS Monitor
   ::JObject:jinit_JObject_0()
   ::initFields_Monitor()
        Self:f_data := l_data
   RETURN Self

    
METHOD compareTo_1(l_componentInterface) CLASS Monitor
        RETURN .T.

    
METHOD toString_0() CLASS Monitor
        RETURN Self:f_data



