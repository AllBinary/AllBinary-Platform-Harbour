// Generated Code Do Not Modify
// package org.allbinary.input
#include "hbclass.ch"

CREATE CLASS AllBinarySensorListener INHERIT JObject
   METHOD jinit_AllBinarySensorListener_0()
   METHOD onSensorChange_0()
ENDCLASS

CREATE CLASS AllBinarySensorListener_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AllBinarySensorListener_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllBinarySensorListener_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllBinarySensorListener_jstatics
   RETURN Self

METHOD jinit_AllBinarySensorListener_0() CLASS AllBinarySensorListener
   RETURN Self

    
METHOD onSensorChange_0() CLASS AllBinarySensorListener
   Break( JR_AbstractMethod( "onSensorChange" ) )
   RETURN NIL



