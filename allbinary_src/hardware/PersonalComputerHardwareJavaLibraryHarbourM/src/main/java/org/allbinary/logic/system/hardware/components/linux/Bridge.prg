// Generated Code Do Not Modify
// package org.allbinary.logic.system.hardware.components.linux
#include "hbclass.ch"

CREATE CLASS Bridge INHERIT JObject
   VAR f_data
   METHOD initFields_Bridge()
   METHOD jifaces()
   METHOD jinit_Bridge_1(l_data)
   METHOD compareTo_1(l_componentInterface)
   METHOD toString_0()
ENDCLASS

CREATE CLASS Bridge_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION Bridge_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Bridge_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Bridge_jstatics
   RETURN Self

METHOD initFields_Bridge() CLASS Bridge
   Bridge_jcls()
   RETURN Self

METHOD jifaces() CLASS Bridge
   RETURN " HardwareComponentInterface BridgeInterface " + ::JObject:jifaces()

    
METHOD jinit_Bridge_1(l_data) CLASS Bridge
   ::JObject:jinit_JObject_0()
   ::initFields_Bridge()
        Self:f_data := l_data
   RETURN Self

    
METHOD compareTo_1(l_componentInterface) CLASS Bridge
        RETURN .T.

    
METHOD toString_0() CLASS Bridge
        RETURN Self:f_data



