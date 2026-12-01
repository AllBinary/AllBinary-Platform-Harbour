// Generated Code Do Not Modify
// package org.allbinary.logic.system.hardware.components.linux
#include "hbclass.ch"

CREATE CLASS HardDriveController INHERIT JObject
   VAR f_data
   METHOD initFields_HardDriveController()
   METHOD jifaces()
   METHOD jinit_HardDriveController_1(l_data)
   METHOD compareTo_1(l_componentInterface)
   METHOD toString_0()
ENDCLASS

CREATE CLASS HardDriveController_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HardDriveController_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HardDriveController_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HardDriveController_jstatics
   RETURN Self

METHOD initFields_HardDriveController() CLASS HardDriveController
   HardDriveController_jcls()
   RETURN Self

METHOD jifaces() CLASS HardDriveController
   RETURN " HardwareComponentInterface HardDriveControllerInterface " + ::JObject:jifaces()

    
METHOD jinit_HardDriveController_1(l_data) CLASS HardDriveController
   ::JObject:jinit_JObject_0()
   ::initFields_HardDriveController()
        Self:f_data := l_data
   RETURN Self

    
METHOD compareTo_1(l_componentInterface) CLASS HardDriveController
        RETURN .T.

    
METHOD toString_0() CLASS HardDriveController
        RETURN Self:f_data



