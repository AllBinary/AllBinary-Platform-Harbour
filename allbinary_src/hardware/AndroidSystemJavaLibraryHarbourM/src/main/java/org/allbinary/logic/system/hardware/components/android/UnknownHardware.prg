// Generated Code Do Not Modify
// package org.allbinary.logic.system.hardware.components.android
#include "hbclass.ch"

CREATE CLASS UnknownHardware INHERIT JObject
   VAR f_data
   METHOD initFields_UnknownHardware()
   METHOD jifaces()
   METHOD jinit_UnknownHardware_1(l_data)
   METHOD compareTo_1(l_componentInterface)
   METHOD toString_0()
ENDCLASS

CREATE CLASS UnknownHardware_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UnknownHardware_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UnknownHardware_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UnknownHardware_jstatics
   RETURN Self

METHOD initFields_UnknownHardware() CLASS UnknownHardware
   UnknownHardware_jcls()
   RETURN Self

METHOD jifaces() CLASS UnknownHardware
   RETURN " HardwareComponentInterface " + ::JObject:jifaces()

    
METHOD jinit_UnknownHardware_1(l_data) CLASS UnknownHardware
   ::JObject:jinit_JObject_0()
   ::initFields_UnknownHardware()
        Self:f_data := l_data
   RETURN Self

    
METHOD compareTo_1(l_componentInterface) CLASS UnknownHardware
        RETURN .T.

    
METHOD toString_0() CLASS UnknownHardware
        RETURN Self:f_data



