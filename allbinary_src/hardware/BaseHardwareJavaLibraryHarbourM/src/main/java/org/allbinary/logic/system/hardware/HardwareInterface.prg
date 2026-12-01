// Generated Code Do Not Modify
// package org.allbinary.logic.system.hardware
#include "hbclass.ch"

CREATE CLASS HardwareInterface INHERIT JObject
   METHOD jinit_HardwareInterface_0()
   METHOD getComponent_1(l_index)
   METHOD toString_0()
   METHOD compareTo_1(l_hardwareInterface)
   METHOD difference_1(l_hardwareInterface)
ENDCLASS

CREATE CLASS HardwareInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HardwareInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HardwareInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HardwareInterface_jstatics
   RETURN Self

METHOD jinit_HardwareInterface_0() CLASS HardwareInterface
   RETURN Self

    
METHOD getComponent_1(l_index) CLASS HardwareInterface
   Break( JR_AbstractMethod( "getComponent" ) )
   RETURN NIL

    
METHOD toString_0() CLASS HardwareInterface
   Break( JR_AbstractMethod( "toString" ) )
   RETURN NIL

    
METHOD compareTo_1(l_hardwareInterface) CLASS HardwareInterface
   Break( JR_AbstractMethod( "compareTo" ) )
   RETURN NIL

    
METHOD difference_1(l_hardwareInterface) CLASS HardwareInterface
   Break( JR_AbstractMethod( "difference" ) )
   RETURN NIL



