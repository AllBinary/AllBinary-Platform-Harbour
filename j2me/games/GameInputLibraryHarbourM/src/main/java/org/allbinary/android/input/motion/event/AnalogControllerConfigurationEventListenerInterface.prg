// Generated Code Do Not Modify
// package org.allbinary.android.input.motion.event
#include "hbclass.ch"

CREATE CLASS AnalogControllerConfigurationEve_b2c4e7f790 INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_AnalogControllerConfigurat_f8111c04fc METHOD jm1()
   MESSAGE onAnalogControllerConfigurationEvent_1 METHOD jm2(l_analogControllerConfigurationEvent)
ENDCLASS

CREATE CLASS AnalogControllerConfigurationEve_b2c4e7f790_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AnalogControllerConfigurationEve_b2c4e7f790_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AnalogControllerConfigurationEve_b2c4e7f790_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AnalogControllerConfigurationEve_b2c4e7f790_jstatics
   RETURN Self

METHOD jifaces() CLASS AnalogControllerConfigurationEve_b2c4e7f790
   RETURN " EventListenerInterface " + ::JObject:jifaces()

METHOD jm1() CLASS AnalogControllerConfigurationEve_b2c4e7f790
   RETURN Self

    
METHOD jm2(l_analogControllerConfigurationEvent) CLASS AnalogControllerConfigurationEve_b2c4e7f790
   Break( JR_AbstractMethod( "onAnalogControllerConfigurationEvent" ) )
   RETURN NIL



