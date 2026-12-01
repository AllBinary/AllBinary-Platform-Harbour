// Generated Code Do Not Modify
// package org.allbinary.logic.system.hardware.components.interfaces
#include "hbclass.ch"

CREATE CLASS HardwareComponentInterface INHERIT JObject
   METHOD jinit_HardwareComponentInterface_0()
   METHOD compareTo_1(l_componentInterface)
   METHOD toString_0()
ENDCLASS

CREATE CLASS HardwareComponentInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HardwareComponentInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HardwareComponentInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HardwareComponentInterface_jstatics
   RETURN Self

METHOD jinit_HardwareComponentInterface_0() CLASS HardwareComponentInterface
   RETURN Self

    
METHOD compareTo_1(l_componentInterface) CLASS HardwareComponentInterface
   Break( JR_AbstractMethod( "compareTo" ) )
   RETURN NIL

    
METHOD toString_0() CLASS HardwareComponentInterface
   Break( JR_AbstractMethod( "toString" ) )
   RETURN NIL



