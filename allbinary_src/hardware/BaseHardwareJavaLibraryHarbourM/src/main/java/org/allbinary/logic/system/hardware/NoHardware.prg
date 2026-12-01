// Generated Code Do Not Modify
// package org.allbinary.logic.system.hardware
#include "hbclass.ch"

CREATE CLASS NoHardware INHERIT JObject
   METHOD initFields_NoHardware()
   METHOD jifaces()
   METHOD jinit_NoHardware_0()
   METHOD getComponent_1(l_index)
   METHOD toString_0()
   METHOD compareTo_1(l_hardwareInterface)
   METHOD difference_1(l_hardwareInterface)
ENDCLASS

CREATE CLASS NoHardware_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION NoHardware_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NoHardware_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NoHardware_jstatics
    ::f_instance := NoHardware():jinit_NoHardware_0()
   RETURN Self

METHOD initFields_NoHardware() CLASS NoHardware
   NoHardware_jcls()
   RETURN Self

METHOD jifaces() CLASS NoHardware
   RETURN " HardwareInterface " + ::JObject:jifaces()

METHOD jinit_NoHardware_0() CLASS NoHardware
   ::JObject:jinit_JObject_0()
   ::initFields_NoHardware()
   RETURN Self

    
METHOD getInstance_0() CLASS NoHardware_jstatics
        RETURN NoHardware_jcls():f_instance

    
METHOD getComponent_1(l_index) CLASS NoHardware
        RETURN NoHardwareComponent_jcls():getInstance_0()

    
METHOD toString_0() CLASS NoHardware
        RETURN e"No Hardware"

    
METHOD compareTo_1(l_hardwareInterface) CLASS NoHardware
        RETURN .T.

    
METHOD difference_1(l_hardwareInterface) CLASS NoHardware
        RETURN StdUtil_jcls():getInstance_0():f_NULL_TABLE



