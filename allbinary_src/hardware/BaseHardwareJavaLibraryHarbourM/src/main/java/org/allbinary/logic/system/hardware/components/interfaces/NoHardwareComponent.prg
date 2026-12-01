// Generated Code Do Not Modify
// package org.allbinary.logic.system.hardware.components.interfaces
#include "hbclass.ch"

CREATE CLASS NoHardwareComponent INHERIT JObject
   METHOD initFields_NoHardwareComponent()
   METHOD jifaces()
   METHOD jinit_NoHardwareComponent_0()
   METHOD compareTo_1(l_componentInterface)
   METHOD toString_0()
ENDCLASS

CREATE CLASS NoHardwareComponent_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION NoHardwareComponent_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NoHardwareComponent_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NoHardwareComponent_jstatics
    ::f_instance := NoHardwareComponent():jinit_NoHardwareComponent_0()
   RETURN Self

METHOD initFields_NoHardwareComponent() CLASS NoHardwareComponent
   NoHardwareComponent_jcls()
   RETURN Self

METHOD jifaces() CLASS NoHardwareComponent
   RETURN " HardwareComponentInterface " + ::JObject:jifaces()

METHOD jinit_NoHardwareComponent_0() CLASS NoHardwareComponent
   ::JObject:jinit_JObject_0()
   ::initFields_NoHardwareComponent()
   RETURN Self

    
METHOD getInstance_0() CLASS NoHardwareComponent_jstatics
        RETURN NoHardwareComponent_jcls():f_instance

    
METHOD compareTo_1(l_componentInterface) CLASS NoHardwareComponent
        IF ( JR_Eq( Self, l_componentInterface ) )
            RETURN .T.
        ENDIF
        RETURN .F.

    
METHOD toString_0() CLASS NoHardwareComponent
        RETURN StringUtil_jcls():getInstance_0():f_NULL_STRING



