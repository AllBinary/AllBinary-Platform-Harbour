// Generated Code Do Not Modify
// package org.allbinary.android.input.motion.event
#include "hbclass.ch"

CREATE CLASS AnalogControllerConfigurationEvent INHERIT AllBinaryEventObject
   MESSAGE initFields_AnalogControllerConfi_b825f53d81 METHOD jm1()
   MESSAGE jinit_AnalogControllerConfigurationEvent_1 METHOD jm2(l_anyType)
ENDCLASS

CREATE CLASS AnalogControllerConfigurationEvent_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AnalogControllerConfigurationEvent_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AnalogControllerConfigurationEvent_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AnalogControllerConfigurationEvent_jstatics
   RETURN Self

METHOD jm1() CLASS AnalogControllerConfigurationEvent
   AnalogControllerConfigurationEvent_jcls()
   RETURN Self

    
METHOD jm2(l_anyType) CLASS AnalogControllerConfigurationEvent
        ::AllBinaryEventObject:jinit_AllBinaryEventObject_1( l_anyType )
        ::initFields_AnalogControllerConfi_b825f53d81()
   RETURN Self



